-- Replacement CFU for the pinned NEORV32 interface. SPDX-License-Identifier: BSD-3-Clause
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
  signal valid : std_ulogic;
  signal sum_lo, sum_hi : signed(16 downto 0);
begin
  process (clk_i, rstn_i)
  begin
    if rstn_i = '0' then
      products <= (others => (others => '0'));
      valid <= '0';
    elsif rising_edge(clk_i) then
      valid <= '0';
      if start_i = '1' and inst_i(6 downto 0) = "0001011"
          and inst_i(14 downto 12) = "000" and inst_i(31 downto 25) = "0000000" then
        for lane in products'range loop
          products(lane) <= signed(rs1_i(8*lane+7 downto 8*lane)) *
                            signed(rs2_i(8*lane+7 downto 8*lane));
        end loop;
        valid <= '1';
      end if;
    end if;
  end process;

  sum_lo <= resize(products(0), 17) + resize(products(1), 17);
  sum_hi <= resize(products(2), 17) + resize(products(3), 17);
  result_o <= std_ulogic_vector(resize(resize(sum_lo, 18) + resize(sum_hi, 18), 32));
  valid_o <= valid;
end architecture;
