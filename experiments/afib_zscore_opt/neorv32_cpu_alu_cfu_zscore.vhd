-- Extended CFU for NEORV32: preserves funct3=000 (dot4) and adds z-score Q12 helpers.
-- funct3=000, funct7=0000000: dot4 (4 x int8*int8, 1-cycle latency)
-- funct3=001, funct7=0000000: zsq_init (clear 48-bit acc_var, latch z_mean <= rs1[15:0])
-- funct3=001, funct7=0000001: zsq_acc2 (acc_var += (s0-mean)^2 + (s1-mean)^2, rs1={s1,s0})
-- funct3=001, funct7=0000010: zsq_rdlo (return acc_var[31:0])
-- funct3=001, funct7=0000011: zsq_rdhi (return zero-ext acc_var[47:32])
-- funct3=010, funct7=0000000: zscale_cfg (latch z_mean <= rs1[15:0], z_inv_q20 <= rs2[24:0])
-- funct3=010, funct7=0000001: zscale_2x (rs1={s1,s0} -> {int8(q1), int8(q0)}, round-half-away>>20, clamp [-127,127])
-- SPDX-License-Identifier: BSD-3-Clause
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity neorv32_cpu_alu_cfu is
  port (
    clk_i    : in  std_ulogic;
    rstn_i   : in  std_ulogic;
    start_i  : in  std_ulogic;
    inst_i   : in  std_ulogic_vector(31 downto 0);
    rs1_i    : in  std_ulogic_vector(31 downto 0);
    rs2_i    : in  std_ulogic_vector(31 downto 0);
    result_o : out std_ulogic_vector(31 downto 0);
    valid_o  : out std_ulogic
  );
end entity;

architecture rtl of neorv32_cpu_alu_cfu is
  type products_t is array (0 to 3) of signed(15 downto 0);
  signal products : products_t;
  signal dot_v    : std_ulogic;
  signal sum_lo, sum_hi : signed(16 downto 0);
  signal dot_res  : std_ulogic_vector(31 downto 0);

  -- z-score state and pipeline registers
  signal z_mean    : signed(15 downto 0);
  signal z_inv_q20 : unsigned(24 downto 0);
  signal acc_var   : unsigned(47 downto 0);

  signal d0_r, d1_r     : signed(16 downto 0);
  signal sq0_r, sq1_r   : unsigned(33 downto 0);
  signal p0_r, p1_r     : signed(42 downto 0);

  signal imm_res, zsc_res : std_ulogic_vector(31 downto 0);
  signal imm_v            : std_ulogic;
  signal zsq_v1, zsq_v2   : std_ulogic;
  signal zsc_v1, zsc_v2, zsc_v3 : std_ulogic;

  function round_clamp_q20(p : signed(42 downto 0)) return signed is
    variable ap : unsigned(42 downto 0);
    variable q  : unsigned(22 downto 0);
    variable s  : signed(8 downto 0);
  begin
    if p(42) = '1' then
      ap := unsigned(-p);
    else
      ap := unsigned(p);
    end if;
    q := resize(shift_right(ap + to_unsigned(524288, 43), 20), 23);
    if q > to_unsigned(127, 23) then
      if p(42) = '1' then
        return to_signed(-127, 8);
      else
        return to_signed(127, 8);
      end if;
    else
      if p(42) = '1' then
        s := -signed('0' & q(7 downto 0));
        return resize(s, 8);
      else
        return signed(q(7 downto 0));
      end if;
    end if;
  end function;
begin
  process (clk_i, rstn_i)
    variable funct3 : std_ulogic_vector(2 downto 0);
    variable funct7 : std_ulogic_vector(6 downto 0);
    variable sq0_v, sq1_v : signed(33 downto 0);
  begin
    if rstn_i = '0' then
      products  <= (others => (others => '0'));
      dot_v     <= '0';
      z_mean    <= (others => '0');
      z_inv_q20 <= (others => '0');
      acc_var   <= (others => '0');
      d0_r      <= (others => '0');
      d1_r      <= (others => '0');
      sq0_r     <= (others => '0');
      sq1_r     <= (others => '0');
      p0_r      <= (others => '0');
      p1_r      <= (others => '0');
      imm_res   <= (others => '0');
      zsc_res   <= (others => '0');
      imm_v     <= '0';
      zsq_v1    <= '0';
      zsq_v2    <= '0';
      zsc_v1    <= '0';
      zsc_v2    <= '0';
      zsc_v3    <= '0';
    elsif rising_edge(clk_i) then
      dot_v  <= '0';
      imm_v  <= '0';
      zsq_v1 <= '0';
      zsq_v2 <= '0';
      zsc_v1 <= '0';
      zsc_v2 <= '0';
      zsc_v3 <= '0';

      -- Pipeline stage transitions for zsq_acc2
      if zsq_v1 = '1' then
        sq0_v := d0_r * d0_r;
        sq1_v := d1_r * d1_r;
        sq0_r  <= unsigned(sq0_v);
        sq1_r  <= unsigned(sq1_v);
        zsq_v2 <= '1';
      end if;
      if zsq_v2 = '1' then
        acc_var <= acc_var + resize(sq0_r, 48) + resize(sq1_r, 48);
      end if;

      -- Pipeline stage transitions for zscale_2x
      if zsc_v1 = '1' then
        p0_r   <= d0_r * signed('0' & z_inv_q20);
        p1_r   <= d1_r * signed('0' & z_inv_q20);
        zsc_v2 <= '1';
      end if;
      if zsc_v2 = '1' then
        zsc_res <= x"0000" &
                   std_ulogic_vector(round_clamp_q20(p1_r)) &
                   std_ulogic_vector(round_clamp_q20(p0_r));
        zsc_v3  <= '1';
      end if;

      -- Instruction decode on start_i
      if start_i = '1' and inst_i(6 downto 0) = "0001011" then
        funct3 := inst_i(14 downto 12);
        funct7 := inst_i(31 downto 25);
        case funct3 is
          when "000" =>
            if funct7 = "0000000" then
              for lane in products'range loop
                products(lane) <= signed(rs1_i(8*lane+7 downto 8*lane)) *
                                  signed(rs2_i(8*lane+7 downto 8*lane));
              end loop;
              dot_v <= '1';
            end if;
          when "001" =>
            case funct7 is
              when "0000000" => -- zsq_init
                acc_var <= (others => '0');
                z_mean  <= signed(rs1_i(15 downto 0));
                imm_res <= (others => '0');
                imm_v   <= '1';
              when "0000001" => -- zsq_acc2
                d0_r   <= resize(signed(rs1_i(15 downto 0)), 17) - resize(z_mean, 17);
                d1_r   <= resize(signed(rs1_i(31 downto 16)), 17) - resize(z_mean, 17);
                zsq_v1 <= '1';
              when "0000010" => -- zsq_rdlo
                imm_res <= std_ulogic_vector(acc_var(31 downto 0));
                imm_v   <= '1';
              when "0000011" => -- zsq_rdhi
                imm_res <= std_ulogic_vector(resize(acc_var(47 downto 32), 32));
                imm_v   <= '1';
              when others =>
                imm_res <= (others => '0');
                imm_v   <= '1';
            end case;
          when "010" =>
            case funct7 is
              when "0000000" => -- zscale_cfg
                z_mean    <= signed(rs1_i(15 downto 0));
                z_inv_q20 <= unsigned(rs2_i(24 downto 0));
                imm_res   <= (others => '0');
                imm_v     <= '1';
              when "0000001" => -- zscale_2x
                d0_r   <= resize(signed(rs1_i(15 downto 0)), 17) - resize(z_mean, 17);
                d1_r   <= resize(signed(rs1_i(31 downto 16)), 17) - resize(z_mean, 17);
                zsc_v1 <= '1';
              when others =>
                imm_res <= (others => '0');
                imm_v   <= '1';
            end case;
          when others =>
            null;
        end case;
      end if;
    end if;
  end process;

  sum_lo   <= resize(products(0), 17) + resize(products(1), 17);
  sum_hi   <= resize(products(2), 17) + resize(products(3), 17);
  dot_res  <= std_ulogic_vector(resize(resize(sum_lo, 18) + resize(sum_hi, 18), 32));

  result_o <= dot_res when dot_v = '1' else
              zsc_res when zsc_v3 = '1' else
              imm_res when imm_v = '1' else
              (others => '0');
  valid_o  <= dot_v or imm_v or zsq_v2 or zsc_v3;
end architecture;
