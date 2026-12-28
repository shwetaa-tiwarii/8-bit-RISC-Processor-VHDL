library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity program_counter is
    Port (
        clk          : in  STD_LOGIC;
        reset        : in  STD_LOGIC;
        pc_enable    : in  STD_LOGIC;
        pc_jump      : in  STD_LOGIC;
        jump_address : in  STD_LOGIC_VECTOR(7 downto 0);
        pc_out       : out STD_LOGIC_VECTOR(7 downto 0)
    );
end program_counter;

architecture Behavioral of program_counter is

    signal pc : unsigned(7 downto 0) := (others => '0');

begin

    process(clk, reset)
    begin
        if reset = '1' then
            pc <= (others => '0');

        elsif rising_edge(clk) then

            if pc_jump = '1' then
                pc <= unsigned(jump_address);

            elsif pc_enable = '1' then
                pc <= pc + 1;

            end if;

        end if;
    end process;

    pc_out <= std_logic_vector(pc);

end Behavioral;