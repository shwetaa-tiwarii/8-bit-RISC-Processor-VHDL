library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity instruction_decoder is
    Port (
        opcode : in STD_LOGIC_VECTOR(3 downto 0);

        is_add   : out STD_LOGIC;
        is_sub   : out STD_LOGIC;
        is_and   : out STD_LOGIC;
        is_or    : out STD_LOGIC;
        is_load  : out STD_LOGIC;
        is_store : out STD_LOGIC;
        is_jump  : out STD_LOGIC;
        is_halt  : out STD_LOGIC
    );
end instruction_decoder;

architecture Behavioral of instruction_decoder is
begin

    process(opcode)
    begin
        -- Default outputs
        is_add   <= '0';
        is_sub   <= '0';
        is_and   <= '0';
        is_or    <= '0';
        is_load  <= '0';
        is_store <= '0';
        is_jump  <= '0';
        is_halt  <= '0';

        case opcode is

            when "0000" => is_add   <= '1';
            when "0001" => is_sub   <= '1';
            when "0010" => is_and   <= '1';
            when "0011" => is_or    <= '1';
            when "0100" => is_load  <= '1';
            when "0101" => is_store <= '1';
            when "0110" => is_jump  <= '1';
            when "0111" => is_halt  <= '1';

            when others =>
                null;

        end case;
    end process;

end Behavioral;