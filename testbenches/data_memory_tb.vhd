library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity data_memory_tb is
end data_memory_tb;

architecture Behavioral of data_memory_tb is

    signal clk          : STD_LOGIC := '0';
    signal write_enable : STD_LOGIC := '0';
    signal address      : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal data_in      : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal data_out     : STD_LOGIC_VECTOR(7 downto 0);

begin

    uut: entity work.data_memory
        port map (
            clk          => clk,
            write_enable => write_enable,
            address      => address,
            data_in      => data_in,
            data_out     => data_out
        );

    -- Clock generation: 20 ns period
    clk_process: process
    begin
        clk <= '0';
        wait for 10 ns;
        clk <= '1';
        wait for 10 ns;
    end process;

    stimulus: process
    begin
        -- Test 1: Write 25 at address 10
        address <= "00001010";
        data_in <= "00011001";
        write_enable <= '1';
        wait for 20 ns;

        -- Test 2: Disable writing and read address 10
        write_enable <= '0';
        wait for 20 ns;

        -- Test 3: Write 50 at address 20
        address <= "00010100";
        data_in <= "00110010";
        write_enable <= '1';
        wait for 20 ns;

        -- Test 4: Read address 20
        write_enable <= '0';
        wait for 20 ns;

        -- Test 5: Read address 10 again
        address <= "00001010";
        wait for 20 ns;

        -- Test 6: Check unwritten address 30
        address <= "00011110";
        wait for 20 ns;

        wait;
    end process;

end Behavioral;