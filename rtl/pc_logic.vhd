library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pc_logic is
    port (
        clk      : in  std_logic;
        reset    : in  std_logic;
        Cond     : in  std_logic_vector(3 downto 0);
        ALUFlags : in  std_logic_vector(3 downto 0); -- N, Z, C, V
        FlagW    : in  std_logic_vector(1 downto 0);
        PCS      : in  std_logic;
        RegW     : in  std_logic;
        MemW     : in  std_logic;
        PCSrc    : out std_logic;
        RegWrite : out std_logic;
        MemWrite : out std_logic
    );
end pc_logic;

architecture behavioral of pc_logic is
    signal FlagWrite : std_logic_vector(1 downto 0);
    signal Flags     : std_logic_vector(3 downto 0) := (others => '0'); -- (3: N, 2: Z, 1: C, 0: V)
    signal CondEx    : std_logic;
begin
    -- 2-bit Flag registers for N, Z (Flags[3:2]) and C, V (Flags[1:0])
    process(clk, reset)
    begin
        if reset = '1' then
            Flags <= (others => '0');
        elsif rising_edge(clk) then
            if FlagWrite(1) = '1' then
                Flags(3 downto 2) <= ALUFlags(3 downto 2);
            end if;
            if FlagWrite(0) = '1' then
                Flags(1 downto 0) <= ALUFlags(1 downto 0);
            end if;
        end if;
    end process;

    -- Condition checking logic: supports full 14 ARM conditions
    process(Cond, Flags)
        variable neg      : std_logic;
        variable zero     : std_logic;
        variable carry    : std_logic;
        variable overflow : std_logic;
    begin
        neg      := Flags(3);
        zero     := Flags(2);
        carry    := Flags(1);
        overflow := Flags(0);

        case Cond is
            when "0000" => CondEx <= zero;                                      -- EQ (Equal / Z = 1)
            when "0001" => CondEx <= not zero;                                  -- NE (Not equal / Z = 0)
            when "0010" => CondEx <= carry;                                     -- CS / HS (Carry set)
            when "0011" => CondEx <= not carry;                                 -- CC / LO (Carry clear)
            when "0100" => CondEx <= neg;                                       -- MI (Minus / negative)
            when "0101" => CondEx <= not neg;                                   -- PL (Plus / positive or zero)
            when "0110" => CondEx <= overflow;                                  -- VS (Overflow)
            when "0111" => CondEx <= not overflow;                              -- VC (No overflow)
            when "1000" => CondEx <= carry and (not zero);                      -- HI (Unsigned higher)
            when "1001" => CondEx <= (not carry) or zero;                       -- LS (Unsigned lower or same)
            when "1010" => CondEx <= not (neg xor overflow);                    -- GE (Signed greater or equal)
            when "1011" => CondEx <= neg xor overflow;                          -- LT (Signed less than)
            when "1100" => CondEx <= (not zero) and (not (neg xor overflow));   -- GT (Signed greater than)
            when "1101" => CondEx <= zero or (neg xor overflow);                -- LE (Signed less or equal)
            when "1110" => CondEx <= '1';                                       -- AL (Always / unconditional)
            when others => CondEx <= '0';
        end case;
    end process;

    -- Update flags only when condition is met
    FlagWrite(1) <= FlagW(1) and CondEx;
    FlagWrite(0) <= FlagW(0) and CondEx;

    -- Gate control signals with condition execution
    PCSrc    <= PCS and CondEx;
    RegWrite <= RegW and CondEx;
    MemWrite <= MemW and CondEx;

end behavioral;
