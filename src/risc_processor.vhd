library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity risc_processor is
    Port (
        clk        : in  STD_LOGIC;
        reset      : in  STD_LOGIC;
        halted     : out STD_LOGIC;
        pc_status  : out STD_LOGIC_VECTOR(7 downto 0);
        acc_status : out STD_LOGIC_VECTOR(7 downto 0)
    );
end risc_processor;

architecture Structural of risc_processor is

    signal pc_out       : STD_LOGIC_VECTOR(7 downto 0);
    signal instruction : STD_LOGIC_VECTOR(9 downto 0);

    signal reg_addr     : STD_LOGIC_VECTOR(1 downto 0);
    signal immediate   : STD_LOGIC_VECTOR(3 downto 0);
    signal opcode      : STD_LOGIC_VECTOR(3 downto 0);

    signal reg_data    : STD_LOGIC_VECTOR(7 downto 0);
    signal acc_data    : STD_LOGIC_VECTOR(7 downto 0);
    signal alu_result  : STD_LOGIC_VECTOR(7 downto 0);
    signal mem_data    : STD_LOGIC_VECTOR(7 downto 0);

    signal alu_sel     : STD_LOGIC_VECTOR(2 downto 0);

    signal pc_enable   : STD_LOGIC;
    signal pc_jump     : STD_LOGIC;
    signal ir_load     : STD_LOGIC;
    signal acc_load    : STD_LOGIC;
    signal reg_write   : STD_LOGIC;
    signal mem_read    : STD_LOGIC;
    signal mem_write   : STD_LOGIC;

    signal jump_address_signal : STD_LOGIC_VECTOR(7 downto 0);
    signal ir_reset_n          : STD_LOGIC;
    signal rf_write_enable     : STD_LOGIC;

begin

    -- Internal signal connections
    jump_address_signal <= "0000" & immediate;
    ir_reset_n <= not reset;
    rf_write_enable <= reg_write and mem_read;

    -- Program Counter
    PC_UNIT: entity work.program_counter
        port map (
            clk          => clk,
            reset        => reset,
            pc_enable    => pc_enable,
            pc_jump      => pc_jump,
            jump_address => jump_address_signal,
            pc_out       => pc_out
        );

    -- Instruction Memory
    IM_UNIT: entity work.instruction_memory
        port map (
            address     => pc_out,
            instruction => instruction
        );

    -- Instruction Register
    IR_UNIT: entity work.instruction_register
        port map (
            clk       => clk,
            clb       => ir_reset_n,
            LoadIR    => ir_load,
            IR_in     => instruction,
            RegAdd    => reg_addr,
            Immediate => immediate,
            Opcode    => opcode
        );

    -- Control Unit
    CU_UNIT: entity work.control_unit
        port map (
            clk       => clk,
            reset     => reset,
            opcode    => opcode,
            pc_enable => pc_enable,
            pc_jump   => pc_jump,
            ir_load   => ir_load,
            acc_load  => acc_load,
            reg_write => reg_write,
            mem_read  => mem_read,
            mem_write => mem_write,
            halted    => halted
        );

    -- Register File
    RF_UNIT: entity work.register_file
        port map (
            clk          => clk,
            reset        => reset,
            write_enable => rf_write_enable,
            read_addr    => reg_addr,
            write_addr   => reg_addr,
            write_data   => mem_data,
            read_data    => reg_data
        );

    -- ALU Selection
    process(opcode)
    begin
        case opcode is
            when "0000" => alu_sel <= "000";
            when "0001" => alu_sel <= "001";
            when "0010" => alu_sel <= "010";
            when "0011" => alu_sel <= "011";
            when others => alu_sel <= "000";
        end case;
    end process;

    -- ALU
    ALU_UNIT: entity work.alu
        port map (
            A         => acc_data,
            B         => reg_data,
            ALU_Sel   => alu_sel,
            Result    => alu_result,
            Carry_Out => open,
            Zero      => open
        );

    -- Accumulator
    ACC_UNIT: entity work.accumulator
        port map (
            clk         => clk,
            reset       => reset,
            load_enable => acc_load,
            data_in     => alu_result,
            data_out    => acc_data
        );

    -- Data Memory
    DM_UNIT: entity work.data_memory
        port map (
            clk          => clk,
            write_enable => mem_write,
            address      => jump_address_signal,
            data_in      => acc_data,
            data_out     => mem_data
        );

    -- Processor Status
    pc_status  <= pc_out;
    acc_status <= acc_data;

end Structural;