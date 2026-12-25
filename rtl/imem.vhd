library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity imem is
    port (
        a  : in  std_logic_vector(31 downto 0);
        rd : out std_logic_vector(31 downto 0)
    );
end imem;

architecture behavioral of imem is
    type ram_type is array (0 to 63) of std_logic_vector(31 downto 0);
    -- Custom test program: Array initialization, backward loop sum, AND/ORR, BEQ/BNE, STR/LDR
    constant ROM : ram_type := (
        0  => X"E04F000F", -- 0x00: SUB  R0, R15, R15   (R0 = 0)
        1  => X"E2801004", -- 0x04: ADD  R1, R0, #4     (R1 = 4, step = 4 bytes)
        2  => X"E2802003", -- 0x08: ADD  R2, R0, #3     (A[0] = 3)
        3  => X"E5802040", -- 0x0C: STR  R2, [R0, #64]  (DMEM[64] <= 3)
        4  => X"E2822002", -- 0x10: ADD  R2, R2, #2     (A[1] = 5)
        5  => X"E5802044", -- 0x14: STR  R2, [R0, #68]  (DMEM[68] <= 5)
        6  => X"E2822002", -- 0x18: ADD  R2, R2, #2     (A[2] = 7)
        7  => X"E5802048", -- 0x1C: STR  R2, [R0, #72]  (DMEM[72] <= 7)
        8  => X"E2822002", -- 0x20: ADD  R2, R2, #2     (A[3] = 9)
        9  => X"E580204C", -- 0x24: STR  R2, [R0, #76]  (DMEM[76] <= 9)
        10 => X"E2803040", -- 0x28: ADD  R3, R0, #64    (R3 = 64, array pointer)
        11 => X"E2804004", -- 0x2C: ADD  R4, R0, #4     (R4 = 4, loop counter)
        12 => X"E2805000", -- 0x30: ADD  R5, R0, #0     (R5 = 0, sum = 0)
        -- LOOP:
        13 => X"E5936000", -- 0x34: LDR  R6, [R3, #0]   (R6 <= DMEM[ptr])
        14 => X"E0855006", -- 0x38: ADD  R5, R5, R6     (sum += A[i])
        15 => X"E0833001", -- 0x3C: ADD  R3, R3, R1     (ptr += 4)
        16 => X"E2544001", -- 0x40: SUBS R4, R4, #1     (counter--, set Z flag)
        17 => X"1AFFFFFA", -- 0x44: BNE  LOOP           (if Z=0 branch back to 0x34)
        -- Post-loop verification (R5 = 3+5+7+9 = 24):
        18 => X"E205700F", -- 0x48: AND  R7, R5, #15    (R7 = 24 & 15 = 8)
        19 => X"E3877004", -- 0x4C: ORR  R7, R7, #4     (R7 = 8 | 4 = 12)
        20 => X"E2558018", -- 0x50: SUBS R8, R5, #24    (R8 = 24 - 24 = 0, Z=1)
        21 => X"0A000000", -- 0x54: BEQ  DONE           (if Z=1 skip trap to 0x5C)
        22 => X"E2807000", -- 0x58: ADD  R7, R0, #0     (Trap instruction: MUST BE SKIPPED)
        -- DONE:
        23 => X"E5805054", -- 0x5C: STR  R5, [R0, #84]  (DMEM[84] <= 24)
        24 => X"E5807058", -- 0x60: STR  R7, [R0, #88]  (DMEM[88] <= 12, SUCCESS)
        -- END:
        25 => X"EAFFFFFE", -- 0x64: B    END            (Infinite loop)
        others => X"E2800000" -- NOP (ADD R0, R0, #0)
    );
begin
    -- Word-aligned addressing: uses A(7 downto 2) to index 64 32-bit words
    rd <= ROM(to_integer(unsigned(a(7 downto 2))));
end behavioral;
