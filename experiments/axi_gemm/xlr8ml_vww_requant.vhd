library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- One input per cycle. The output appears 12 edges after the initial setup
-- of valid_i, counting the edge that accepts the input. Bounds and zero
-- point belong to the tile configuration and stay stable until it drains.
entity xlr8ml_vww_requant is
  generic (
    INDEX_WIDTH : positive := 4
  );
  port (
    clk, resetn, valid_i : in std_logic;
    index_i               : in unsigned(INDEX_WIDTH-1 downto 0);
    raw_i, bias_i, multiplier_i : in signed(31 downto 0);
    exponent_i            : in signed(5 downto 0);
    zero_i, min_i, max_i   : in signed(7 downto 0);
    valid_o               : out std_logic;
    index_o               : out unsigned(INDEX_WIDTH-1 downto 0);
    value_o               : out signed(7 downto 0)
  );
end entity;

architecture rtl of xlr8ml_vww_requant is
  constant last_stage_c : natural := 11;
  constant int32_min_c : signed(31 downto 0) := x"80000000";
  constant int32_max_c : signed(31 downto 0) := x"7fffffff";
  type index_pipe_t is array (0 to last_stage_c) of unsigned(INDEX_WIDTH-1 downto 0);
  type shift_pipe_t is array (1 to 7) of unsigned(4 downto 0);
  signal valid_s : std_logic_vector(0 to last_stage_c);
  signal index_s : index_pipe_t;
  signal right_shift : shift_pipe_t;
  signal saturate_mul : std_logic_vector(3 to 6);

  signal raw_0, bias_0, multiplier_0 : signed(31 downto 0);
  signal exponent_0 : signed(5 downto 0);
  signal biased_1, multiplier_1, scaled_2, multiplier_2 : signed(31 downto 0);
  signal left_shift_1 : unsigned(4 downto 0);
  signal low_3 : unsigned(31 downto 0);
  signal cross_a_3, cross_b_3 : signed(32 downto 0);
  signal high_3, high_4 : signed(31 downto 0);
  signal low_4 : unsigned(15 downto 0);
  signal cross_4 : signed(33 downto 0);
  signal low_5 : unsigned(16 downto 0);
  signal low_6 : unsigned(17 downto 0);
  signal high_5, high_6, rounded_7, floor_8 : signed(31 downto 0);
  signal remainder_8, threshold_8 : unsigned(31 downto 0);
  signal offset_9, adjusted_10 : signed(32 downto 0);
  signal increment_9 : std_logic;
  signal value_11 : signed(7 downto 0);

  attribute use_dsp : string;
  attribute use_dsp of low_3, cross_a_3, cross_b_3, high_3 : signal is "yes";
begin
  valid_o <= valid_s(last_stage_c);
  index_o <= index_s(last_stage_c);
  value_o <= value_11;

  control : process(clk, resetn)
  begin
    if resetn = '0' then
      valid_s <= (others => '0');
    elsif rising_edge(clk) then
      valid_s <= valid_i & valid_s(0 to last_stage_c-1);
    end if;
  end process;

  datapath : process(clk)
    variable high_word : signed(31 downto 0);
    variable shift_count : natural range 0 to 31;
    variable mask, threshold : unsigned(31 downto 0);
  begin
    if rising_edge(clk) then
      index_s(0) <= index_i;
      for stage in 1 to last_stage_c loop
        index_s(stage) <= index_s(stage-1);
      end loop;
      for stage in 2 to 7 loop
        right_shift(stage) <= right_shift(stage-1);
      end loop;
      for stage in 4 to 6 loop
        saturate_mul(stage) <= saturate_mul(stage-1);
      end loop;

      if valid_i = '1' then
        raw_0 <= raw_i;
        bias_0 <= bias_i;
        multiplier_0 <= multiplier_i;
        exponent_0 <= exponent_i;
      end if;
      if valid_s(0) = '1' then
        biased_1 <= raw_0 + bias_0;
        multiplier_1 <= multiplier_0;
        if exponent_0(5) = '1' then
          left_shift_1 <= (others => '0');
          right_shift(1) <= resize(unsigned(-exponent_0), 5);
        else
          left_shift_1 <= unsigned(exponent_0(4 downto 0));
          right_shift(1) <= (others => '0');
        end if;
      end if;
      if valid_s(1) = '1' then
        scaled_2 <= shift_left(biased_1, to_integer(left_shift_1));
        multiplier_2 <= multiplier_1;
      end if;

      if valid_s(2) = '1' then
        -- Split the signed 32x32 product into four DSP-sized products. The
        -- low halves are unsigned; the upper halves carry the original signs.
        low_3 <= unsigned(scaled_2(15 downto 0)) * unsigned(multiplier_2(15 downto 0));
        cross_a_3 <= signed('0' & scaled_2(15 downto 0)) * multiplier_2(31 downto 16);
        cross_b_3 <= scaled_2(31 downto 16) * signed('0' & multiplier_2(15 downto 0));
        high_3 <= scaled_2(31 downto 16) * multiplier_2(31 downto 16);
        saturate_mul(3) <= '0';
        if scaled_2 = int32_min_c and multiplier_2 = int32_min_c then
          saturate_mul(3) <= '1';
        end if;
      end if;
      if valid_s(3) = '1' then
        cross_4 <= resize(cross_a_3, 34) + resize(cross_b_3, 34);
        low_4 <= low_3(31 downto 16);
        high_4 <= high_3;
      end if;
      if valid_s(4) = '1' then
        low_5 <= resize(low_4, 17) + resize(unsigned(cross_4(15 downto 0)), 17);
        high_5 <= high_4 + resize(cross_4(33 downto 16), 32);
      end if;
      if valid_s(5) = '1' then
        -- Round Q31 with (product + 2^30) >> 31. Bits 0..15 cannot
        -- carry into the retained result because the round offset has
        -- zeros there. low_6 holds the middle word and its carry.
        low_6 <= resize(low_5, 18) + to_unsigned(2**14, 18);
        high_6 <= high_5;
      end if;
      if valid_s(6) = '1' then
        high_word := high_6 + signed(resize(low_6(17 downto 16), 32));
        if saturate_mul(6) = '1' then
          rounded_7 <= int32_max_c;
        else
          rounded_7 <= high_word(30 downto 0) & low_6(15);
        end if;
      end if;

      if valid_s(7) = '1' then
        shift_count := to_integer(right_shift(7));
        mask := (others => '0');
        threshold := (others => '0');
        for bit_index in 0 to 31 loop
          if shift_count > bit_index then
            mask(bit_index) := '1';
          end if;
          -- Negative values round away from zero on an exact half.
          if (rounded_7(31) = '1' and shift_count = bit_index + 1)
             or (rounded_7(31) = '0' and shift_count > bit_index + 1) then
            threshold(bit_index) := '1';
          end if;
        end loop;
        floor_8 <= shift_right(rounded_7, shift_count);
        remainder_8 <= unsigned(rounded_7) and mask;
        threshold_8 <= threshold;
      end if;
      if valid_s(8) = '1' then
        offset_9 <= resize(floor_8, 33) + resize(zero_i, 33);
        increment_9 <= '0';
        if remainder_8 > threshold_8 then
          increment_9 <= '1';
        end if;
      end if;
      if valid_s(9) = '1' then
        adjusted_10 <= offset_9 + signed(resize(unsigned'(0 => increment_9), 33));
      end if;
      if valid_s(10) = '1' then
        if adjusted_10 < resize(min_i, 33) then
          value_11 <= min_i;
        elsif adjusted_10 > resize(max_i, 33) then
          value_11 <= max_i;
        else
          value_11 <= resize(adjusted_10, 8);
        end if;
      end if;
    end if;
  end process;
end architecture;
