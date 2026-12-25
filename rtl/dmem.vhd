library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity dmem is
    port (
        clk : in  std_logic;
        we  : in  std_logic;
        a   : in  std_logic_vector(31 downto 0);
        wd  : in  std_logic_vector(31 downto 0);
        rd  : out std_logic_vector(31 downto 0)
    );
end dmem;

architecture behavioral of dmem is
    type ram_type is array (0 to 63) of std_logic_vector(31 downto 0);
    signal mem : ram_type := (others => (others => '0'));
begin
    -- Synchronous write on rising clock edge
    process(clk)
    begin
        if rising_edge(clk) then
            if we = '1' then
                mem(to_integer(unsigned(a(7 downto 2)))) <= wd;
            end if;
        end if;
    end process;

    -- Asynchronous read for single-cycle CPU execution
    rd <= mem(to_integer(unsigned(a(7 downto 2))));

end behavioral;
