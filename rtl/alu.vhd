library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    port (
        a          : in  std_logic_vector(31 downto 0);
        b          : in  std_logic_vector(31 downto 0);
        ALUControl : in  std_logic_vector(1 downto 0);
        Result     : out std_logic_vector(31 downto 0);
        ALUFlags   : out std_logic_vector(3 downto 0) -- N, Z, C, V
    );
end alu;

architecture behavioral of alu is
    signal b_eff   : std_logic_vector(31 downto 0);
    signal cin     : unsigned(0 downto 0);
    signal sum     : unsigned(32 downto 0);
    signal res_int : std_logic_vector(31 downto 0);
    signal flag_n  : std_logic;
    signal flag_z  : std_logic;
    signal flag_c  : std_logic;
    signal flag_v  : std_logic;
begin
    -- Effective B operand and carry-in for subtraction
    b_eff <= not b when ALUControl(0) = '1' else b;
    cin   <= "1"   when ALUControl(0) = '1' else "0";

    -- 33-bit addition for carry out calculation
    sum <= unsigned('0' & a) + unsigned('0' & b_eff) + cin;

    -- ALU Result multiplexer
    process(a, b, sum, ALUControl)
    begin
        case ALUControl is
            when "00" => -- ADD
                res_int <= std_logic_vector(sum(31 downto 0));
            when "01" => -- SUB
                res_int <= std_logic_vector(sum(31 downto 0));
            when "10" => -- AND
                res_int <= a and b;
            when "11" => -- ORR
                res_int <= a or b;
            when others =>
                res_int <= (others => '0');
        end case;
    end process;

    Result <= res_int;

    -- Flag generation
    flag_n <= res_int(31);
    flag_z <= '1' when res_int = X"00000000" else '0';
    flag_c <= sum(32) when ALUControl(1) = '0' else '0';
    -- Overflow flag: valid for arithmetic operations
    flag_v <= (not (a(31) xor b(31) xor ALUControl(0))) and (a(31) xor res_int(31))
              when ALUControl(1) = '0' else '0';

    ALUFlags <= flag_n & flag_z & flag_c & flag_v;

end behavioral;
