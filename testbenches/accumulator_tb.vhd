library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity accumulator_tb is
end accumulator_tb;

architecture Behavioral of accumulator_tb is

    signal clk         : STD_LOGIC := '0';
    signal reset       : STD_LOGIC := '0';
    signal load_enable : STD_LOGIC := '0';
    signal data_in     : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal data_out    : STD_LOGIC_VECTOR(7 downto 0);

begin

    uut: entity work.accumulator
        port map (
            clk         => clk,
            reset       => reset,
            load_enable => load_enable,
            data_in     => data_in,
            data_out    => data_out
        );

    -- Clock generation: 20 ns period
    clk_process: process
    begin
        clk <= '0';
        wait for 10 ns;
        clk <= '1';
        wait for 10 ns;
    end process;

    stimulus: process
    begin
        -- Test 1: Reset
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        -- Test 2: Load value 5
        data_in <= "00000101";
        load_enable <= '1';
        wait for 20 ns;

        -- Test 3: Load value 8
        data_in <= "00001000";
        wait for 20 ns;

        -- Test 4: Hold previous value (8)
        load_enable <= '0';
        data_in <= "00001111";
        wait for 20 ns;

        -- Test 5: Load value 15
        load_enable <= '1';
        wait for 20 ns;

        -- Test 6: Reset again
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        wait;
    end process;

end Behavioral;