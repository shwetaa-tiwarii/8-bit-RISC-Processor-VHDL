library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_memory is
    Port (
        address     : in  STD_LOGIC_VECTOR(7 downto 0);
        instruction : out STD_LOGIC_VECTOR(9 downto 0)
    );
end instruction_memory;

architecture Behavioral of instruction_memory is

    type memory_array is array (0 to 255) of
        STD_LOGIC_VECTOR(9 downto 0);

    signal ROM : memory_array := (
        0 => "0000000100", -- LOAD R0, address 0
        1 => "0100010100", -- LOAD R1, address 1
        2 => "0000000000", -- ADD R0
        3 => "0100000000", -- ADD R1
        4 => "0000100101", -- STORE address 2
        5 => "0000000111", -- HALT

        others => "0000000000"
    );

begin

    instruction <= ROM(to_integer(unsigned(address)));

end Behavioral;