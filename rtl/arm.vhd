library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity arm is
    port (
        clk       : in  std_logic;
        reset     : in  std_logic;
        PC        : out std_logic_vector(31 downto 0);
        Instr     : in  std_logic_vector(31 downto 0);
        MemWrite  : out std_logic;
        ALUResult : out std_logic_vector(31 downto 0);
        WriteData : out std_logic_vector(31 downto 0);
        ReadData  : in  std_logic_vector(31 downto 0)
    );
end arm;

architecture structural of arm is
    signal RegSrc     : std_logic_vector(1 downto 0);
    signal RegWrite   : std_logic;
    signal ImmSrc     : std_logic_vector(1 downto 0);
    signal ALUSrc     : std_logic;
    signal ALUControl : std_logic_vector(1 downto 0);
    signal MemtoReg   : std_logic;
    signal PCSrc      : std_logic;
    signal ALUFlags   : std_logic_vector(3 downto 0);
begin
    -- Control Unit
    c: entity work.controller
        port map (
            clk        => clk,
            reset      => reset,
            Instr      => Instr(31 downto 12),
            ALUFlags   => ALUFlags,
            RegSrc     => RegSrc,
            RegWrite   => RegWrite,
            ImmSrc     => ImmSrc,
            ALUSrc     => ALUSrc,
            ALUControl => ALUControl,
            MemWrite   => MemWrite,
            MemtoReg   => MemtoReg,
            PCSrc      => PCSrc
        );

    -- Datapath
    dp: entity work.datapath
        port map (
            clk        => clk,
            reset      => reset,
            RegSrc     => RegSrc,
            RegWrite   => RegWrite,
            ImmSrc     => ImmSrc,
            ALUSrc     => ALUSrc,
            ALUControl => ALUControl,
            MemtoReg   => MemtoReg,
            PCSrc      => PCSrc,
            Instr      => Instr,
            ReadData   => ReadData,
            ALUFlags   => ALUFlags,
            PC         => PC,
            ALUResult  => ALUResult,
            WriteData  => WriteData
        );

end structural;
