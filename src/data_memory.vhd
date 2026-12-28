library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity data_memory is
    Port (
        clk          : in  STD_LOGIC;
        write_enable : in  STD_LOGIC;
        address      : in  STD_LOGIC_VECTOR(7 downto 0);
        data_in      : in  STD_LOGIC_VECTOR(7 downto 0);
        data_out     : out STD_LOGIC_VECTOR(7 downto 0)
    );
end data_memory;

architecture Behavioral of data_memory is

    type memory_array is array (0 to 255) of
        STD_LOGIC_VECTOR(7 downto 0);

    signal RAM : memory_array := (
        0 => x"05",
        1 => x"03",
        others => x"00"
    );

begin

    -- Synchronous write
    process(clk)
    begin
        if rising_edge(clk) then
            if write_enable = '1' then
                RAM(to_integer(unsigned(address))) <= data_in;
            end if;
        end if;
    end process;

    -- Asynchronous read
    data_out <= RAM(to_integer(unsigned(address)));

end Behavioral;