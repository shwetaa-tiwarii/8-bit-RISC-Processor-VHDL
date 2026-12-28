library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port (
        A         : in  STD_LOGIC_VECTOR(7 downto 0);
        B         : in  STD_LOGIC_VECTOR(7 downto 0);
        ALU_Sel   : in  STD_LOGIC_VECTOR(2 downto 0);
        Result    : out STD_LOGIC_VECTOR(7 downto 0);
        Carry_Out : out STD_LOGIC;
        Zero      : out STD_LOGIC
    );
end alu;

architecture Behavioral of alu is

begin

    process(A, B, ALU_Sel)

        variable temp : unsigned(8 downto 0);

    begin

        temp := (others => '0');

        case ALU_Sel is

            when "000" =>
                temp := ('0' & unsigned(A)) +
                        ('0' & unsigned(B));

            when "001" =>
                temp := ('0' & unsigned(A)) -
                        ('0' & unsigned(B));

            when "010" =>
                temp(7 downto 0) :=
                        unsigned(A and B);

            when "011" =>
                temp(7 downto 0) :=
                        unsigned(A or B);

            when "100" =>
                temp(7 downto 0) :=
                        unsigned(A xor B);

            when "101" =>
                temp(7 downto 0) :=
                        unsigned(not A);

            when "110" =>
                temp := ('0' & unsigned(A)) + 1;

            when "111" =>
                temp := ('0' & unsigned(A)) - 1;

            when others =>
                temp := (others => '0');

        end case;

        Result <= std_logic_vector(temp(7 downto 0));
        Carry_Out <= temp(8);
        if temp(7 downto 0) = "00000000" then Zero <= '1' ;
        else 
        Zero <= '0' ;
        end if;

    end process;

   

end Behavioral;