library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit_tb is
end control_unit_tb;

architecture Behavioral of control_unit_tb is

    signal clk       : STD_LOGIC := '0';
    signal reset     : STD_LOGIC := '0';
    signal opcode    : STD_LOGIC_VECTOR(3 downto 0) := "0000";

    signal pc_enable : STD_LOGIC;
    signal pc_jump   : STD_LOGIC;
    signal ir_load   : STD_LOGIC;
    signal acc_load  : STD_LOGIC;
    signal reg_write : STD_LOGIC;
    signal mem_read  : STD_LOGIC;
    signal mem_write : STD_LOGIC;
    signal halted    : STD_LOGIC;

begin

    uut: entity work.control_unit
        port map (
            clk       => clk,
            reset     => reset,
            opcode    => opcode,
            pc_enable => pc_enable,
            pc_jump   => pc_jump,
            ir_load   => ir_load,
            acc_load  => acc_load,
            reg_write => reg_write,
            mem_read  => mem_read,
            mem_write => mem_write,
            halted    => halted
        );

    clk <= not clk after 10 ns;

    stimulus: process
    begin
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        -- Allow FETCH and DECODE
        wait for 40 ns;

        -- ADD
        opcode <= "0000";
        wait for 20 ns;

        -- LOAD
        opcode <= "0100";
        wait for 60 ns;

        -- STORE
        opcode <= "0101";
        wait for 60 ns;

        -- JUMP
        opcode <= "0110";
        wait for 60 ns;

        -- HALT
        opcode <= "0111";
        wait for 60 ns;

        wait;
    end process;

end Behavioral;