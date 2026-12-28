library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity program_counter_tb is
end program_counter_tb;

architecture Behavioral of program_counter_tb is

    signal clk          : STD_LOGIC := '0';
    signal reset        : STD_LOGIC := '0';
    signal pc_enable    : STD_LOGIC := '0';
    signal pc_jump      : STD_LOGIC := '0';
    signal jump_address : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal pc_out       : STD_LOGIC_VECTOR(7 downto 0);

begin

    uut: entity work.program_counter
        port map (
            clk          => clk,
            reset        => reset,
            pc_enable    => pc_enable,
            pc_jump      => pc_jump,
            jump_address => jump_address,
            pc_out       => pc_out
        );

    clk <= not clk after 10 ns;

    stimulus: process
    begin

        -- Reset
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        -- Normal increment
        pc_enable <= '1';
        wait for 60 ns;

        -- Hold PC
        pc_enable <= '0';
        wait for 20 ns;

        -- Jump to address 10
        jump_address <= x"0A";
        pc_jump <= '1';
        wait for 20 ns;

        -- Resume normal increment
        pc_jump <= '0';
        pc_enable <= '1';
        wait for 40 ns;

        -- Jump to address 25
        pc_enable <= '0';
        jump_address <= x"19";
        pc_jump <= '1';
        wait for 20 ns;

        wait;

    end process;

end Behavioral;