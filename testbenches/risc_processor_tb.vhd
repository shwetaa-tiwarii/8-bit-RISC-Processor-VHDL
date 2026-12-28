library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity risc_processor_tb is
end risc_processor_tb;

architecture Behavioral of risc_processor_tb is

    signal clk        : STD_LOGIC := '0';
    signal reset      : STD_LOGIC := '1';
    signal halted     : STD_LOGIC;
    signal pc_status  : STD_LOGIC_VECTOR(7 downto 0);
    signal acc_status : STD_LOGIC_VECTOR(7 downto 0);

begin

    -- Clock generation: 10 ns period
    clk <= not clk after 5 ns;

    -- Processor instance
    DUT: entity work.risc_processor
        port map (
            clk        => clk,
            reset      => reset,
            halted     => halted,
            pc_status  => pc_status,
            acc_status => acc_status
        );

    -- Test sequence
    stimulus: process
    begin

        -- Apply reset
        reset <= '1';
        wait for 20 ns;

        -- Release reset
        reset <= '0';

        -- Wait for processor execution
        wait for 500 ns;

        -- Check HALT
        assert halted = '1'
            report "ERROR: Processor did not reach HALT"
            severity failure;

        report "SUCCESS: Processor reached HALT"
            severity note;

        report "Final PC and ACC values are visible in waveform"
            severity note;

        wait;
    end process;

end Behavioral;