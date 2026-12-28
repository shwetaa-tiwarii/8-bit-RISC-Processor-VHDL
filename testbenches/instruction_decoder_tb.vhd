library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity instruction_decoder_tb is
end instruction_decoder_tb;

architecture Behavioral of instruction_decoder_tb is

    signal opcode : STD_LOGIC_VECTOR(3 downto 0);

    signal is_add   : STD_LOGIC;
    signal is_sub   : STD_LOGIC;
    signal is_and   : STD_LOGIC;
    signal is_or    : STD_LOGIC;
    signal is_load  : STD_LOGIC;
    signal is_store : STD_LOGIC;
    signal is_jump  : STD_LOGIC;
    signal is_halt  : STD_LOGIC;

begin

    uut: entity work.instruction_decoder
        port map (
            opcode   => opcode,
            is_add   => is_add,
            is_sub   => is_sub,
            is_and   => is_and,
            is_or    => is_or,
            is_load  => is_load,
            is_store => is_store,
            is_jump  => is_jump,
            is_halt  => is_halt
        );

    stimulus: process
    begin
        opcode <= "0000"; wait for 20 ns; -- ADD
        opcode <= "0001"; wait for 20 ns; -- SUB
        opcode <= "0010"; wait for 20 ns; -- AND
        opcode <= "0011"; wait for 20 ns; -- OR
        opcode <= "0100"; wait for 20 ns; -- LOAD
        opcode <= "0101"; wait for 20 ns; -- STORE
        opcode <= "0110"; wait for 20 ns; -- JUMP
        opcode <= "0111"; wait for 20 ns; -- HALT

        opcode <= "1000"; wait for 20 ns; -- Invalid opcode

        wait;
    end process;

end Behavioral;