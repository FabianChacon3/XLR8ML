library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_vww_requant is
end entity;

architecture test of tb_vww_requant is
  subtype int32_t is signed(31 downto 0);
  subtype int8_t is signed(7 downto 0);
  signal clk : std_logic := '0';
  signal resetn, valid_i, valid_o : std_logic := '0';
  signal index_i, index_o : unsigned(3 downto 0) := (others => '0');
  signal raw_i, bias_i, multiplier_i : int32_t := (others => '0');
  signal exponent_i : signed(5 downto 0) := (others => '0');
  signal zero_i, min_i, max_i, value_o : int8_t := (others => '0');

  -- Direct full-width oracle for the two original rounding steps.
  function reference(raw, bias, multiplier : int32_t; exponent : integer;
                     zero, minimum, maximum : int8_t) return int8_t is
    variable scaled, rounded : int32_t;
    variable product : signed(63 downto 0);
    variable right_shift : natural;
    variable mask, remainder, threshold : unsigned(31 downto 0);
    variable result : signed(32 downto 0);
  begin
    scaled := raw + bias;
    right_shift := 0;
    if exponent > 0 then
      scaled := shift_left(scaled, exponent);
    else
      right_shift := -exponent;
    end if;
    if scaled = x"80000000" and multiplier = x"80000000" then
      rounded := x"7fffffff";
    else
      product := scaled * multiplier;
      rounded := resize(shift_right(product + to_signed(2**30, 64), 31), 32);
    end if;
    mask := shift_left(to_unsigned(1, 32), right_shift) - 1;
    remainder := unsigned(rounded) and mask;
    threshold := shift_right(mask, 1);
    if rounded(31) = '1' then
      threshold := threshold + 1;
    end if;
    result := resize(shift_right(rounded, right_shift), 33) + resize(zero, 33);
    if remainder > threshold then
      result := result + 1;
    end if;
    if result < resize(minimum, 33) then
      return minimum;
    elsif result > resize(maximum, 33) then
      return maximum;
    end if;
    return resize(result, 8);
  end function;
begin
  clk <= not clk after 5 ns;
  dut : entity work.xlr8ml_vww_requant
    port map (clk, resetn, valid_i, index_i, raw_i, bias_i, multiplier_i, exponent_i,
              zero_i, min_i, max_i, valid_o, index_o, value_o);

  stimulus : process
    type values_t is array (0 to 11) of int8_t;
    type indices_t is array (0 to 11) of unsigned(3 downto 0);
    variable expected : values_t;
    variable tags : indices_t;
    variable valid : std_logic_vector(0 to 11) := (others => '0');
    variable checked, tick_count : natural := 0;
    variable state : unsigned(31 downto 0) := x"735af219";
    variable value, bias, multiplier : int32_t;

    procedure random_word(variable word : out int32_t) is
    begin
      state := state xor shift_left(state, 13);
      state := state xor shift_right(state, 17);
      state := state xor shift_left(state, 5);
      word := signed(state);
    end procedure;

    procedure tick(send : std_logic; raw, bias, multiplier : int32_t;
                   exponent : integer) is
    begin
      wait until falling_edge(clk);
      valid_i <= send;
      index_i <= to_unsigned(tick_count mod 16, 4);
      raw_i <= raw;
      bias_i <= bias;
      multiplier_i <= multiplier;
      exponent_i <= to_signed(exponent, 6);
      for stage in 11 downto 1 loop
        expected(stage) := expected(stage-1);
        tags(stage) := tags(stage-1);
      end loop;
      valid := send & valid(0 to 10);
      if send = '1' then
        expected(0) := reference(raw, bias, multiplier, exponent, zero_i, min_i, max_i);
        tags(0) := to_unsigned(tick_count mod 16, 4);
      end if;
      tick_count := tick_count + 1;
      wait until rising_edge(clk);
      wait for 1 ns;
      assert valid_o = valid(11) report "Valid latency mismatch" severity failure;
      if valid(11) = '1' then
        assert index_o = tags(11) and value_o = expected(11)
          report "Result or index mismatch at tick " & natural'image(tick_count) severity failure;
        checked := checked + 1;
      end if;
    end procedure;

    procedure bubble is
    begin
      tick('0', x"00000000", x"00000000", x"00000000", 0);
    end procedure;
  begin
    min_i <= to_signed(-128, 8);
    max_i <= to_signed(127, 8);
    wait for 21 ns;
    resetn <= '1';
    tick('1', x"80000000", x"00000000", x"80000000", -25);
    tick('1', x"ffffffff", x"00000000", x"40000000", 0);
    tick('1', x"00000001", x"00000000", x"40000000", 0);
    tick('1', x"fffffffd", x"00000000", x"7fffffff", -1);
    tick('1', x"00000003", x"00000000", x"7fffffff", -1);
    for sample in 0 to 4095 loop
      random_word(value);
      random_word(bias);
      random_word(multiplier);
      tick('1', value, bias, multiplier, (sample mod 62) - 31);
      if sample mod 7 = 0 then bubble; end if;
    end loop;
    for stage in 1 to 12 loop bubble; end loop;
    assert checked = 4101 report "First batch count mismatch" severity failure;

    zero_i <= to_signed(-12, 8);
    min_i <= to_signed(-12, 8);
    max_i <= to_signed(109, 8);
    for sample in 0 to 511 loop
      random_word(value);
      random_word(multiplier);
      tick('1', value, x"00000000", multiplier, -(sample mod 9) - 23);
    end loop;
    for stage in 1 to 12 loop bubble; end loop;
    assert checked = 4613 report "Final checked count mismatch" severity failure;

    -- A reset while a sample is in flight must discard its tag and output.
    tick('1', x"00000003", x"00000000", x"7fffffff", 0);
    resetn <= '0';
    valid_i <= '0';
    valid := (others => '0');
    wait for 11 ns;
    resetn <= '1';
    for stage in 1 to 12 loop bubble; end loop;
    assert checked = 4613 report "Reset did not flush an in-flight sample" severity failure;
    report "VWW_REQUANT_TEST_PASS," & natural'image(checked);
    std.env.finish;
  end process;
end architecture;
