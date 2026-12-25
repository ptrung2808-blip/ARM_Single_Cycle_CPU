library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity datapath is
    port (
        clk        : in  std_logic;
        reset      : in  std_logic;
        RegSrc     : in  std_logic_vector(1 downto 0);
        RegWrite   : in  std_logic;
        ImmSrc     : in  std_logic_vector(1 downto 0);
        ALUSrc     : in  std_logic;
        ALUControl : in  std_logic_vector(1 downto 0);
        MemtoReg   : in  std_logic;
        PCSrc      : in  std_logic;
        Instr      : in  std_logic_vector(31 downto 0);
        ReadData   : in  std_logic_vector(31 downto 0);
        ALUFlags   : out std_logic_vector(3 downto 0);
        PC         : out std_logic_vector(31 downto 0);
        ALUResult  : out std_logic_vector(31 downto 0);
        WriteData  : out std_logic_vector(31 downto 0)
    );
end datapath;

architecture structural of datapath is
    signal PCNext        : std_logic_vector(31 downto 0);
    signal PC_int        : std_logic_vector(31 downto 0);
    signal PCPlus4       : std_logic_vector(31 downto 0);
    signal PCPlus8       : std_logic_vector(31 downto 0);
    signal ExtImm        : std_logic_vector(31 downto 0);
    signal RA1           : std_logic_vector(3 downto 0);
    signal RA2           : std_logic_vector(3 downto 0);
    signal SrcA          : std_logic_vector(31 downto 0);
    signal WriteData_int : std_logic_vector(31 downto 0);
    signal SrcB          : std_logic_vector(31 downto 0);
    signal ALUResult_int : std_logic_vector(31 downto 0);
    signal Result        : std_logic_vector(31 downto 0);
begin
    -- Program Counter Register
    pcreg: entity work.pc
        generic map (WIDTH => 32)
        port map (
            clk   => clk,
            reset => reset,
            d     => PCNext,
            q     => PC_int
        );
    PC <= PC_int;

    -- PC Adders
    PCPlus4 <= std_logic_vector(unsigned(PC_int) + 4);
    PCPlus8 <= std_logic_vector(unsigned(PCPlus4) + 4);

    -- Next PC Multiplexer
    pcmux: entity work.mux
        generic map (WIDTH => 32)
        port map (
            d0 => PCPlus4,
            d1 => Result,
            s  => PCSrc,
            y  => PCNext
        );

    -- Register file address multiplexers
    ra1mux: entity work.mux
        generic map (WIDTH => 4)
        port map (
            d0 => Instr(19 downto 16),
            d1 => X"F",
            s  => RegSrc(0),
            y  => RA1
        );

    ra2mux: entity work.mux
        generic map (WIDTH => 4)
        port map (
            d0 => Instr(3 downto 0),
            d1 => Instr(15 downto 12),
            s  => RegSrc(1),
            y  => RA2
        );

    -- Register File (16 x 32-bit registers, R15 provides PCPlus8)
    rf: entity work.regfile
        port map (
            clk => clk,
            we3 => RegWrite,
            ra1 => RA1,
            ra2 => RA2,
            wa3 => Instr(15 downto 12),
            wd3 => Result,
            r15 => PCPlus8,
            rd1 => SrcA,
            rd2 => WriteData_int
        );
    WriteData <= WriteData_int;

    -- Immediate Extend Unit
    ext: entity work.extend
        port map (
            Instr  => Instr(23 downto 0),
            ImmSrc => ImmSrc,
            ExtImm => ExtImm
        );

    -- ALU Operand B Multiplexer
    srcbmux: entity work.mux
        generic map (WIDTH => 32)
        port map (
            d0 => WriteData_int,
            d1 => ExtImm,
            s  => ALUSrc,
            y  => SrcB
        );

    -- 32-bit Arithmetic Logic Unit (ALU)
    alu_inst: entity work.alu
        port map (
            a          => SrcA,
            b          => SrcB,
            ALUControl => ALUControl,
            Result     => ALUResult_int,
            ALUFlags   => ALUFlags
        );
    ALUResult <= ALUResult_int;

    -- Result Multiplexer
    resmux: entity work.mux
        generic map (WIDTH => 32)
        port map (
            d0 => ALUResult_int,
            d1 => ReadData,
            s  => MemtoReg,
            y  => Result
        );

end structural;
