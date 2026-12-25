library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity regfile is
    port (
        clk : in  std_logic;
        we3 : in  std_logic;
        ra1 : in  std_logic_vector(3 downto 0);
        ra2 : in  std_logic_vector(3 downto 0);
        wa3 : in  std_logic_vector(3 downto 0);
        wd3 : in  std_logic_vector(31 downto 0);
        r15 : in  std_logic_vector(31 downto 0);
        rd1 : out std_logic_vector(31 downto 0);
        rd2 : out std_logic_vector(31 downto 0)
    );
end regfile;

architecture behavioral of regfile is
    type ram_type is array (0 to 14) of std_logic_vector(31 downto 0);
    signal mem : ram_type := (others => (others => '0'));
begin
    -- Synchronous write on rising clock edge
    process(clk)
    begin
        if rising_edge(clk) then
            if we3 = '1' then
                if to_integer(unsigned(wa3)) < 15 then
                    mem(to_integer(unsigned(wa3))) <= wd3;
                end if;
            end if;
        end if;
    end process;

    -- Asynchronous dual read ports with R15 (PC+8) override
    rd1 <= r15 when ra1 = X"F" else mem(to_integer(unsigned(ra1)));
    rd2 <= r15 when ra2 = X"F" else mem(to_integer(unsigned(ra2)));

end behavioral;
