library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity controller is
    port (
        clk        : in  std_logic;
        reset      : in  std_logic;
        Instr      : in  std_logic_vector(31 downto 12);
        ALUFlags   : in  std_logic_vector(3 downto 0);
        RegSrc     : out std_logic_vector(1 downto 0);
        RegWrite   : out std_logic;
        ImmSrc     : out std_logic_vector(1 downto 0);
        ALUSrc     : out std_logic;
        ALUControl : out std_logic_vector(1 downto 0);
        MemWrite   : out std_logic;
        MemtoReg   : out std_logic;
        PCSrc      : out std_logic
    );
end controller;

architecture structural of controller is
    signal RegW   : std_logic;
    signal MemW   : std_logic;
    signal Branch : std_logic;
    signal ALUOp  : std_logic;
    signal FlagW  : std_logic_vector(1 downto 0);
    signal PCS    : std_logic;
begin
    -- Main instruction decoder
    md: entity work.main_decoder
        port map (
            Op       => Instr(27 downto 26),
            Funct    => Instr(25 downto 20),
            RegSrc   => RegSrc,
            ImmSrc   => ImmSrc,
            ALUSrc   => ALUSrc,
            MemtoReg => MemtoReg,
            RegW     => RegW,
            MemW     => MemW,
            Branch   => Branch,
            ALUOp    => ALUOp
        );

    -- ALU operation decoder
    ad: entity work.alu_decoder
        port map (
            ALUOp      => ALUOp,
            Funct      => Instr(24 downto 20),
            ALUControl => ALUControl,
            FlagW      => FlagW
        );

    -- PC write condition logic: Branch or write to R15 (Instr[15:12] = 15)
    PCS <= ((Instr(15) and Instr(14) and Instr(13) and Instr(12)) and RegW) or Branch;

    -- PC Logic and flag storage
    pl: entity work.pc_logic
        port map (
            clk      => clk,
            reset    => reset,
            Cond     => Instr(31 downto 28),
            ALUFlags => ALUFlags,
            FlagW    => FlagW,
            PCS      => PCS,
            RegW     => RegW,
            MemW     => MemW,
            PCSrc    => PCSrc,
            RegWrite => RegWrite,
            MemWrite => MemWrite
        );

end structural;
