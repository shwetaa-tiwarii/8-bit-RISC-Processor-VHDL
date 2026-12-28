library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_2to1_tb is
end mux_2to1_tb;

architecture Behavioral of mux_2to1_tb is

    signal input0  : STD_LOGIC_VECTOR(7 downto 0);
    signal input1  : STD_LOGIC_VECTOR(7 downto 0);
    signal sel     : STD_LOGIC := '0';
    signal mux_out : STD_LOGIC_VECTOR(7 downto 0);

begin

    uut: entity work.mux_2to1
        port map (
            input0  => input0,
            input1  => input1,
            sel     => sel,
            mux_out => mux_out
        );

    stimulus: process
    begin
        -- Test 1: Select input0
        input0 <= "00000101";
        input1 <= "00001010";
        sel <= '0';
        wait for 20 ns;

        -- Test 2: Select input1
        sel <= '1';
        wait for 20 ns;

        -- Test 3: Change input1
        input1 <= "00001111";
        wait for 20 ns;

        -- Test 4: Switch back to input0
        sel <= '0';
        wait for 20 ns;

        -- Test 5: Change input0
        input0 <= "00010100";
        wait for 20 ns;

        wait;
    end process;

end Behavioral;