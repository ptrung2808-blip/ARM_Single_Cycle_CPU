library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library UNISIM;
use UNISIM.vcomponents.all;

entity top_zedboard is
    port (
        CLK_100M : in  std_logic;                     -- Pin Y9 (100 MHz oscillator)
        RST_BTN  : in  std_logic;                     -- Pin P16 (BTNC Center button)
        SW       : in  std_logic_vector(7 downto 0);  -- Switches SW0 - SW7
        LEDS     : out std_logic_vector(7 downto 0)   -- LEDs LD0 - LD7
    );
end top_zedboard;

architecture structural of top_zedboard is
    -- Clock & reset synchronizer signals
    signal cpu_clk      : std_logic;
    signal rst_sync     : std_logic_vector(1 downto 0) := "11";
    signal reset_cpu    : std_logic;

    -- CPU interconnection signals
    signal PC           : std_logic_vector(31 downto 0);
    signal Instr        : std_logic_vector(31 downto 0);
    signal ALUResult    : std_logic_vector(31 downto 0);
    signal WriteData    : std_logic_vector(31 downto 0);
    signal DataAdr      : std_logic_vector(31 downto 0);
    signal MemWrite     : std_logic;

    signal success_reg  : std_logic := '0';
    signal success_data : std_logic_vector(7 downto 0) := (others => '0');
    signal sum_data     : std_logic_vector(7 downto 0) := (others => '0');
begin
    -- 2-stage synchronizer for asynchronous Reset button
    process(CLK_100M)
    begin
        if rising_edge(CLK_100M) then
            rst_sync <= rst_sync(0) & RST_BTN;
        end if;
    end process;
    reset_cpu <= rst_sync(1);

    -- Global clock buffer for full 100 MHz CPU clock
    cpu_bufg: BUFG
        port map (
            I => CLK_100M,
            O => cpu_clk
        );

    -- Instantiate ARM Single-Cycle System (arm + imem + dmem)
    u_top: entity work.top
        port map (
            clk       => cpu_clk,
            reset     => reset_cpu,
            PC        => PC,
            Instr     => Instr,
            ALUResult => ALUResult,
            WriteData => WriteData,
            DataAdr   => DataAdr,
            MemWrite  => MemWrite
        );

    -- Latch DMEM[84] (array sum = 24) and DMEM[88] (final result = 12)
    process(cpu_clk, reset_cpu)
    begin
        if reset_cpu = '1' then
            success_reg  <= '0';
            success_data <= (others => '0');
            sum_data     <= (others => '0');
        elsif rising_edge(cpu_clk) then
            if MemWrite = '1' then
                if DataAdr(7 downto 0) = X"54" then
                    sum_data <= WriteData(7 downto 0);
                elsif DataAdr(7 downto 0) = X"58" then
                    success_reg  <= '1';
                    success_data <= WriteData(7 downto 0);
                end if;
            end if;
        end if;
    end process;

    -- 8 distinct LED display modes selected by SW(2 downto 0)
    process(SW, success_reg, success_data, sum_data, PC, Instr, MemWrite)
    begin
        case SW(2 downto 0) is
            when "000" => -- 0x8C: Success flag + DMEM[88] = 12
                LEDS <= success_reg & success_data(6 downto 0);
            when "001" => -- 0x64: Final PC address (B END)
                LEDS <= PC(7 downto 0);
            when "010" => -- 0xFE: Low byte of final instruction (EAFFFFFE)
                LEDS <= Instr(7 downto 0);
            when "011" => -- 0xEA: High byte of final instruction (EAFFFFFE)
                LEDS <= Instr(31 downto 24);
            when "100" => -- 0x0C: Raw DMEM[88] = 12
                LEDS <= success_data;
            when "101" => -- 0x18: Raw DMEM[84] = 24 (array sum)
                LEDS <= sum_data;
            when "110" => -- 0xFF: Byte 1 of final instruction (all 8 LEDs on)
                LEDS <= Instr(15 downto 8);
            when others => -- "111" -> 0x80: Status flags (Success & MemWrite)
                LEDS <= success_reg & MemWrite & "000000";
        end case;
    end process;

end structural;