library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity instruction_register is
    Port (
        clk       : in  STD_LOGIC;
        clb       : in  STD_LOGIC;
        LoadIR    : in  STD_LOGIC;
        IR_in     : in  STD_LOGIC_VECTOR(9 downto 0);

        RegAdd    : out STD_LOGIC_VECTOR(1 downto 0);
        Immediate : out STD_LOGIC_VECTOR(3 downto 0);
        Opcode    : out STD_LOGIC_VECTOR(3 downto 0)
    );
end instruction_register;

architecture Behavioral of instruction_register is

    signal IR : STD_LOGIC_VECTOR(9 downto 0);

begin

    process(clk, clb)
    begin
        if clb = '0' then
            IR <= (others => '0');

        elsif rising_edge(clk) then
            if LoadIR = '1' then
                IR <= IR_in;
            end if;
        end if;
    end process;

    RegAdd    <= IR(9 downto 8);
    Immediate <= IR(7 downto 4);
    Opcode    <= IR(3 downto 0);

end Behavioral;