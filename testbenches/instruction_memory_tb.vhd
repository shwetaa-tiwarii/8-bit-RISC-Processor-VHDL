library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity instruction_memory_tb is
end instruction_memory_tb;

architecture Behavioral of instruction_memory_tb is

    signal address     : STD_LOGIC_VECTOR(7 downto 0);
    signal instruction : STD_LOGIC_VECTOR(9 downto 0);

begin

    uut: entity work.instruction_memory
        port map (
            address     => address,
            instruction => instruction
        );

    stimulus: process
    begin

        address <= "00000000";
        wait for 20 ns;

        address <= "00000001";
        wait for 20 ns;

        address <= "00000010";
        wait for 20 ns;

        address <= "00000011";
        wait for 20 ns;

        address <= "00000100";
        wait for 20 ns;

        address <= "00000101";
        wait for 20 ns;

        address <= "00000110";
        wait for 20 ns;

        address <= "00000111";
        wait for 20 ns;

        address <= "00001000";
        wait for 20 ns;

        wait;

    end process;

end Behavioral;