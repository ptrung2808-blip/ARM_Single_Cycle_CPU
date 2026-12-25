library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity main_decoder is
    port (
        Op       : in  std_logic_vector(1 downto 0);
        Funct    : in  std_logic_vector(5 downto 0);
        RegSrc   : out std_logic_vector(1 downto 0);
        ImmSrc   : out std_logic_vector(1 downto 0);
        ALUSrc   : out std_logic;
        MemtoReg : out std_logic;
        RegW     : out std_logic;
        MemW     : out std_logic;
        Branch   : out std_logic;
        ALUOp    : out std_logic
    );
end main_decoder;

architecture behavioral of main_decoder is
    signal controls : std_logic_vector(9 downto 0);
begin
    process(Op, Funct)
    begin
        case Op is
            when "00" => -- Data-processing
                if Funct(5) = '0' then
                    -- DP Register: RegSrc=00, ImmSrc=XX(00), ALUSrc=0, MemtoReg=0, RegW=1, MemW=0, Branch=0, ALUOp=1
                    controls <= "0000001001";
                else
                    -- DP Immediate: RegSrc=X0(00), ImmSrc=00, ALUSrc=1, MemtoReg=0, RegW=1, MemW=0, Branch=0, ALUOp=1
                    controls <= "0000101001";
                end if;

            when "01" => -- Memory instructions
                if Funct(0) = '0' then
                    -- STR: RegSrc=10, ImmSrc=01, ALUSrc=1, MemtoReg=X(0), RegW=0, MemW=1, Branch=0, ALUOp=0
                    controls <= "1001100100";
                else
                    -- LDR: RegSrc=00, ImmSrc=01, ALUSrc=1, MemtoReg=1, RegW=1, MemW=0, Branch=0, ALUOp=0
                    controls <= "0001111000";
                end if;

            when "10" => -- Branch B
                -- Branch: RegSrc=01, ImmSrc=10, ALUSrc=1, MemtoReg=0, RegW=0, MemW=0, Branch=1, ALUOp=0
                controls <= "0110100010";

            when others =>
                controls <= (others => '0');
        end case;
    end process;

    RegSrc   <= controls(9 downto 8);
    ImmSrc   <= controls(7 downto 6);
    ALUSrc   <= controls(5);
    MemtoReg <= controls(4);
    RegW     <= controls(3);
    MemW     <= controls(2);
    Branch   <= controls(1);
    ALUOp    <= controls(0);

end behavioral;
