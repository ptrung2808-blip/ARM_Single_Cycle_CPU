library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alu_decoder is
    port (
        ALUOp      : in  std_logic;
        Funct      : in  std_logic_vector(4 downto 0); -- Funct(4:1) is cmd, Funct(0) is S
        ALUControl : out std_logic_vector(1 downto 0);
        FlagW      : out std_logic_vector(1 downto 0)
    );
end alu_decoder;

architecture behavioral of alu_decoder is
begin
    process(ALUOp, Funct)
    begin
        if ALUOp = '0' then
            -- Address calculation for LDR/STR and Branch target: ALU performs ADD
            ALUControl <= "00";
            FlagW      <= "00";
        else
            -- Data-processing instructions
            case Funct(4 downto 1) is
                when "0100" => -- ADD
                    ALUControl <= "00";
                    FlagW      <= Funct(0) & Funct(0);
                when "0010" => -- SUB
                    ALUControl <= "01";
                    FlagW      <= Funct(0) & Funct(0);
                when "0000" => -- AND
                    ALUControl <= "10";
                    FlagW      <= Funct(0) & '0';
                when "1100" => -- ORR
                    ALUControl <= "11";
                    FlagW      <= Funct(0) & '0';
                when others =>
                    ALUControl <= "00";
                    FlagW      <= "00";
            end case;
        end if;
    end process;
end behavioral;
