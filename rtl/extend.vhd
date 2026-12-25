library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity extend is
    port (
        Instr  : in  std_logic_vector(23 downto 0);
        ImmSrc : in  std_logic_vector(1 downto 0);
        ExtImm : out std_logic_vector(31 downto 0)
    );
end extend;

architecture behavioral of extend is
begin
    process(Instr, ImmSrc)
    begin
        case ImmSrc is
            -- 8-bit unsigned immediate (Data processing)
            when "00" =>
                ExtImm <= X"000000" & Instr(7 downto 0);
            -- 12-bit unsigned immediate (Memory offset: LDR, STR)
            when "01" =>
                ExtImm <= X"00000" & Instr(11 downto 0);
            -- 24-bit two's complement sign-extended, shifted left by 2 (Branch: B)
            when "10" =>
                ExtImm <= (31 downto 26 => Instr(23)) & Instr(23 downto 0) & "00";
            when others =>
                ExtImm <= (others => '0');
        end case;
    end process;
end behavioral;
