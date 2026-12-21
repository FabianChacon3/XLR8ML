-- Minimal RISCOF compliance testbench for NEORV32 (6232d44c) via GHDL.
-- Maps 4 MiB byte-addressed XBUS RAM at 0x80000000..0x803FFFFF.
-- Signature dump trigger:
--   0x90000000 (write): begin_signature address
--   0x90000004 (write): end_signature address
--   0x90000008 (write): dump 32-bit hex lines [begin_sig, end_sig) to SIG_FILE and stop.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;

library neorv32;
use neorv32.neorv32_package.all;

entity neorv32_riscof_tb is
  generic (
    MEM_FILE : string  := "mem.hex";
    SIG_FILE : string  := "dut.signature";
    MAX_CYC  : integer := 1000000
  );
end entity;

architecture sim of neorv32_riscof_tb is
  constant RAM_WORDS : natural := 1048576; -- 4 MiB (0x80000000..0x803FFFFF)
  type ram_t is array (0 to RAM_WORDS - 1) of std_ulogic_vector(31 downto 0);

  impure function load_mem(fname : string) return ram_t is
    file f : text open read_mode is fname;
    variable l : line;
    variable m : ram_t := (others => (others => '0'));
    variable idx : natural := 0;
    variable v : std_ulogic_vector(31 downto 0);
  begin
    while not endfile(f) and idx < RAM_WORDS loop
      readline(f, l);
      if l'length >= 8 then
        hread(l, v);
        m(idx) := v;
        idx := idx + 1;
      end if;
    end loop;
    return m;
  end function;

  signal clk        : std_ulogic := '0';
  signal rstn       : std_ulogic := '0';
  signal xbus_adr   : std_ulogic_vector(31 downto 0);
  signal xbus_dat_o : std_ulogic_vector(31 downto 0);
  signal xbus_dat_i : std_ulogic_vector(31 downto 0) := (others => '0');
  signal xbus_we    : std_ulogic;
  signal xbus_sel   : std_ulogic_vector(3 downto 0);
  signal xbus_stb   : std_ulogic;
  signal xbus_cyc   : std_ulogic;
  signal xbus_ack   : std_ulogic := '0';
  signal xbus_err   : std_ulogic := '0';

  signal sig_begin : unsigned(31 downto 0) := (others => '0');
  signal sig_end   : unsigned(31 downto 0) := (others => '0');
  signal sim_done  : boolean := false;
begin
  clk <= not clk after 5 ns when not sim_done else '0';
  rstn <= '0', '1' after 50 ns;

  dut : entity neorv32.neorv32_top
    generic map (
      CLOCK_FREQUENCY   => 100_000_000,
      BOOT_MODE_SELECT  => 1,
      BOOT_ADDR_CUSTOM  => x"80000000",
      IMEM_EN           => false,
      DMEM_EN           => false,
      XBUS_EN           => true,
      XBUS_TIMEOUT      => 0,
      RISCV_ISA_C       => false,
      RISCV_ISA_M       => true,
      RISCV_ISA_Zicntr  => true,
      CPU_FAST_MUL_EN   => true,
      CPU_FAST_SHIFT_EN => true,
      ICACHE_EN         => false,
      DCACHE_EN         => false,
      IO_UART0_EN       => false
    )
    port map (
      clk_i      => clk,
      rstn_i     => rstn,
      xbus_adr_o => xbus_adr,
      xbus_dat_o => xbus_dat_o,
      xbus_we_o  => xbus_we,
      xbus_sel_o => xbus_sel,
      xbus_stb_o => xbus_stb,
      xbus_cyc_o => xbus_cyc,
      xbus_dat_i => xbus_dat_i,
      xbus_ack_i => xbus_ack,
      xbus_err_i => xbus_err
    );

  mem_proc : process(clk)
    variable ram : ram_t := load_mem(MEM_FILE);
    variable addr_off : natural;
    variable w_idx : natural;
    variable cyc : integer := 0;
    file sf : text;
    variable sl : line;
    variable s_start, s_stop : natural;
    variable status : file_open_status;
  begin
    if rising_edge(clk) then
      xbus_ack   <= '0';
      xbus_err   <= '0';
      xbus_dat_i <= (others => '0');

      if rstn = '1' then
        cyc := cyc + 1;
        if cyc > MAX_CYC then
          report "RISCOF_TIMEOUT after " & integer'image(cyc) & " cycles" severity error;
          sim_done <= true;
        end if;

        if xbus_stb = '1' and xbus_cyc = '1' and xbus_ack = '0' then
          if xbus_adr(31 downto 22) = "1000000000" then -- 0x80000000..0x803FFFFF (4 MiB)
            addr_off := to_integer(unsigned(xbus_adr(21 downto 2)));
            if xbus_we = '1' then
              for b in 0 to 3 loop
                if xbus_sel(b) = '1' then
                  ram(addr_off)(8*b+7 downto 8*b) := xbus_dat_o(8*b+7 downto 8*b);
                end if;
              end loop;
            else
              xbus_dat_i <= ram(addr_off);
            end if;
            xbus_ack <= '1';
          elsif xbus_adr(31 downto 4) = x"9000000" then -- MMIO control (outside NEORV32 internal IO)
            if xbus_we = '1' then
              case xbus_adr(3 downto 0) is
                when x"0" => sig_begin <= unsigned(xbus_dat_o);
                when x"4" => sig_end   <= unsigned(xbus_dat_o);
                when x"8" =>
                  file_open(status, sf, SIG_FILE, write_mode);
                  if status /= open_ok then
                    report "Cannot open signature file " & SIG_FILE severity failure;
                  end if;
                  s_start := to_integer(sig_begin(21 downto 2));
                  s_stop  := to_integer(sig_end(21 downto 2));
                  if s_stop > RAM_WORDS then s_stop := RAM_WORDS; end if;
                  w_idx := s_start;
                  while w_idx < s_stop loop
                    hwrite(sl, ram(w_idx));
                    writeline(sf, sl);
                    w_idx := w_idx + 1;
                  end loop;
                  file_close(sf);
                  report "RISCOF_DONE cyc=" & integer'image(cyc) severity note;
                  sim_done <= true;
                when others => null;
              end case;
            end if;
            xbus_ack <= '1';
          else
            xbus_err <= '1';
          end if;
        end if;
      end if;
    end if;
  end process;
end architecture;
