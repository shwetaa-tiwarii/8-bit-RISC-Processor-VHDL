library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alu_tb is
end alu_tb;

architecture Behavioral of alu_tb is

    signal A         : STD_LOGIC_VECTOR(7 downto 0);
    signal B         : STD_LOGIC_VECTOR(7 downto 0);
    signal ALU_Sel   : STD_LOGIC_VECTOR(2 downto 0);
    signal Result    : STD_LOGIC_VECTOR(7 downto 0);
    signal Carry_Out : STD_LOGIC;
    signal Zero      : STD_LOGIC;

begin

    uut: entity work.alu
        port map (
            A         => A,
            B         => B,
            ALU_Sel   => ALU_Sel,
            Result    => Result,
            Carry_Out => Carry_Out,
            Zero      => Zero
        );

    stimulus: process
    begin

        -- ADDITION
        A <= "00000101";
        B <= "00000011";
        ALU_Sel <= "000";
        wait for 10 ns;

        -- SUBTRACTION
        A <= "00001000";
        B <= "00000011";
        ALU_Sel <= "001";
        wait for 10 ns;

        -- AND
        A <= "00001100";
        B <= "00001010";
        ALU_Sel <= "010";
        wait for 10 ns;

        -- OR
        A <= "00001100";
        B <= "00001010";
        ALU_Sel <= "011";
        wait for 10 ns;

        -- XOR
        A <= "00001100";
        B <= "00001010";
        ALU_Sel <= "100";
        wait for 10 ns;

        -- NOT
        A <= "00001100";
        B <= "00000000";
        ALU_Sel <= "101";
        wait for 10 ns;

        -- INCREMENT
        A <= "00000101";
        B <= "00000000";
        ALU_Sel <= "110";
        wait for 10 ns;

        -- DECREMENT
        A <= "00000101";
        B <= "00000000";
        ALU_Sel <= "111";
        wait for 10 ns;

        -- ZERO FLAG TEST
        A <= "00000101";
        B <= "00000101";
        ALU_Sel <= "001";
        wait for 10 ns;

        wait;

    end process;

end Behavioral;