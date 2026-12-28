library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity register_file_tb is
end register_file_tb;

architecture Behavioral of register_file_tb is

    signal clk          : STD_LOGIC := '0';
    signal reset        : STD_LOGIC := '0';
    signal write_enable : STD_LOGIC := '0';
    signal read_addr    : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal write_addr   : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal write_data   : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal read_data    : STD_LOGIC_VECTOR(7 downto 0);

begin

    uut: entity work.register_file
        port map (
            clk          => clk,
            reset        => reset,
            write_enable => write_enable,
            read_addr    => read_addr,
            write_addr   => write_addr,
            write_data   => write_data,
            read_data    => read_data
        );

    clk <= not clk after 10 ns;

    stimulus: process
    begin
        -- Reset
        reset <= '1';
        wait for 20 ns;
        reset <= '0';
        wait for 10 ns;

        -- Write 10 into R0
        write_enable <= '1';
        write_addr <= "00";
        write_data <= x"0A";
        wait for 20 ns;

        -- Write 20 into R1
        write_addr <= "01";
        write_data <= x"14";
        wait for 20 ns;

        -- Write 30 into R2
        write_addr <= "10";
        write_data <= x"1E";
        wait for 20 ns;

        -- Write 40 into R3
        write_addr <= "11";
        write_data <= x"28";
        wait for 20 ns;

        -- Disable writing and read R0
        write_enable <= '0';
        read_addr <= "00";
        wait for 10 ns;

        -- Read R1
        read_addr <= "01";
        wait for 10 ns;

        -- Read R2
        read_addr <= "10";
        wait for 10 ns;

        -- Read R3
        read_addr <= "11";
        wait for 10 ns;

        -- Verify R1 remains unchanged when writing is disabled
        write_addr <= "01";
        write_data <= x"FF";
        wait for 10 ns;

        wait;
    end process;

end Behavioral;