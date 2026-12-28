library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit is
    Port (
        clk       : in  STD_LOGIC;
        reset     : in  STD_LOGIC;
        opcode    : in  STD_LOGIC_VECTOR(3 downto 0);

        pc_enable : out STD_LOGIC;
        pc_jump   : out STD_LOGIC;
        ir_load   : out STD_LOGIC;
        acc_load  : out STD_LOGIC;
        reg_write : out STD_LOGIC;
        mem_read  : out STD_LOGIC;
        mem_write : out STD_LOGIC;
        halted    : out STD_LOGIC
    );
end control_unit;

architecture Behavioral of control_unit is

    type state_type is (FETCH, DECODE, EXECUTE, HALT);
    signal state : state_type := FETCH;

begin

    process(clk, reset)
    begin
        if reset = '1' then
            state <= FETCH;

        elsif rising_edge(clk) then
            case state is

                when FETCH =>
                    state <= DECODE;

                when DECODE =>
                    state <= EXECUTE;

                when EXECUTE =>
                    if opcode = "0111" then
                        state <= HALT;
                    else
                        state <= FETCH;
                    end if;

                when HALT =>
                    state <= HALT;

            end case;
        end if;
    end process;

    process(state, opcode)
    begin
        pc_enable <= '0';
        pc_jump   <= '0';
        ir_load   <= '0';
        acc_load  <= '0';
        reg_write <= '0';
        mem_read  <= '0';
        mem_write <= '0';
        halted    <= '0';

        case state is

            when FETCH =>
                pc_enable <= '1';
                ir_load   <= '1';

            when DECODE =>
                null;

            when EXECUTE =>

                case opcode is

                    when "0000" | "0001" |
                         "0010" | "0011" =>
                        acc_load <= '1';

                    when "0100" =>
                        mem_read  <= '1';
                        reg_write <= '1';

                    when "0101" =>
                        mem_write <= '1';

                    when "0110" =>
                        pc_jump <= '1';

                    when "0111" =>
                        null;

                    when others =>
                        null;

                end case;

            when HALT =>
                halted <= '1';

        end case;
    end process;

end Behavioral;