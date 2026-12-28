library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity register_file is
    Port (
        clk          : in  STD_LOGIC;
        reset        : in  STD_LOGIC;
        write_enable : in  STD_LOGIC;
        read_addr    : in  STD_LOGIC_VECTOR(1 downto 0);
        write_addr   : in  STD_LOGIC_VECTOR(1 downto 0);
        write_data   : in  STD_LOGIC_VECTOR(7 downto 0);
        read_data    : out STD_LOGIC_VECTOR(7 downto 0)
    );
end register_file;

architecture Behavioral of register_file is

    type register_array is array (0 to 3)
        of STD_LOGIC_VECTOR(7 downto 0);

    signal registers : register_array :=
        (others => (others => '0'));

begin

    process(clk, reset)
    begin
        if reset = '1' then
            registers <= (others => (others => '0'));

        elsif rising_edge(clk) then
            if write_enable = '1' then
                registers(to_integer(unsigned(write_addr)))
                    <= write_data;
            end if;
        end if;
    end process;

    read_data <= registers(to_integer(unsigned(read_addr)));

end Behavioral;