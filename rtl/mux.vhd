library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux is
    generic (
        WIDTH : integer := 32
    );
    port (
        d0 : in  std_logic_vector(WIDTH-1 downto 0);
        d1 : in  std_logic_vector(WIDTH-1 downto 0);
        s  : in  std_logic;
        y  : out std_logic_vector(WIDTH-1 downto 0)
    );
end mux;

architecture behavioral of mux is
begin
    y <= d1 when s = '1' else d0;
end behavioral;
