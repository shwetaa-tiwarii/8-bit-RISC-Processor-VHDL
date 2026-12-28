library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ir_tb is
end ir_tb;

architecture Behavioral of ir_tb is

    signal clk       : STD_LOGIC := '0';
    signal clb       : STD_LOGIC := '1';
    signal LoadIR    : STD_LOGIC := '0';
    signal IR_in     : STD_LOGIC_VECTOR(9 downto 0) := (others => '0');

    signal RegAdd    : STD_LOGIC_VECTOR(1 downto 0);
    signal Immediate : STD_LOGIC_VECTOR(3 downto 0);
    signal Opcode    : STD_LOGIC_VECTOR(3 downto 0);

begin

    uut: entity work.instruction_register
        port map (
            clk       => clk,
            clb       => clb,
            LoadIR    => LoadIR,
            IR_in     => IR_in,
            RegAdd    => RegAdd,
            Immediate => Immediate,
            Opcode    => Opcode
        );

    -- Clock generation
    clk_process: process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    -- Test cases
    stimulus: process
    begin

        -- RESET TEST
        clb <= '0';
        wait for 10 ns;

        clb <= '1';

        -- LOAD TEST 1
        IR_in <= "1010110011";
        LoadIR <= '1';
        wait for 20 ns;

        -- HOLD TEST
        LoadIR <= '0';
        IR_in <= "0101010101";
        wait for 20 ns;

        -- LOAD TEST 2
        LoadIR <= '1';
        wait for 20 ns;

        -- RESET AGAIN
        clb <= '0';
        wait for 10 ns;

        clb <= '1';
        wait;

    end process;

end Behavioral;