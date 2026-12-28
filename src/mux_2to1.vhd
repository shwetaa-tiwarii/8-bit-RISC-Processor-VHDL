library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_2to1 is
    Port (
        input0  : in  STD_LOGIC_VECTOR(7 downto 0);
        input1  : in  STD_LOGIC_VECTOR(7 downto 0);
        sel     : in  STD_LOGIC;
        mux_out : out STD_LOGIC_VECTOR(7 downto 0)
    );
end mux_2to1;

architecture Behavioral of mux_2to1 is
begin

    process(input0, input1, sel)
    begin
        if sel = '0' then
            mux_out <= input0;
        else
            mux_out <= input1;
        end if;
    end process;

end Behavioral;