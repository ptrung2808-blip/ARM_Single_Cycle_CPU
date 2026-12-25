library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top is
    port (
        clk       : in  std_logic;
        reset     : in  std_logic;
        PC        : out std_logic_vector(31 downto 0);
        Instr     : out std_logic_vector(31 downto 0);
        ALUResult : out std_logic_vector(31 downto 0);
        WriteData : out std_logic_vector(31 downto 0);
        DataAdr   : out std_logic_vector(31 downto 0);
        MemWrite  : out std_logic
    );
end top;

architecture structural of top is
    signal PC_int        : std_logic_vector(31 downto 0);
    signal Instr_int     : std_logic_vector(31 downto 0);
    signal ReadData      : std_logic_vector(31 downto 0);
    signal WriteData_int : std_logic_vector(31 downto 0);
    signal DataAdr_int   : std_logic_vector(31 downto 0);
    signal MemWrite_int  : std_logic;
begin
    -- ARM Single-Cycle Processor Core
    arm_inst: entity work.arm
        port map (
            clk       => clk,
            reset     => reset,
            PC        => PC_int,
            Instr     => Instr_int,
            MemWrite  => MemWrite_int,
            ALUResult => DataAdr_int,
            WriteData => WriteData_int,
            ReadData  => ReadData
        );

    -- Instruction Memory (ROM)
    imem_inst: entity work.imem
        port map (
            a  => PC_int,
            rd => Instr_int
        );

    -- Data Memory (RAM)
    dmem_inst: entity work.dmem
        port map (
            clk => clk,
            we  => MemWrite_int,
            a   => DataAdr_int,
            wd  => WriteData_int,
            rd  => ReadData
        );

    PC        <= PC_int;
    Instr     <= Instr_int;
    ALUResult <= DataAdr_int;
    DataAdr   <= DataAdr_int;
    WriteData <= WriteData_int;
    MemWrite  <= MemWrite_int;

end structural;
