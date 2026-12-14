																								 																		 library ieee;
use ieee.std_logic_1164.all;

entity mux4to1_32bit is
    port (
        sel : in  std_logic_vector(1 downto 0);
        d0  : in  std_logic_vector(31 downto 0); -- 00: Registro B
        d1  : in  std_logic_vector(31 downto 0); -- 01: Constante 4
        d2  : in  std_logic_vector(31 downto 0); -- 10: Inmediato I / L / S
        d3  : in  std_logic_vector(31 downto 0); -- 11: Inmediato B (Branch)
        y   : out std_logic_vector(31 downto 0)
    );
end entity mux4to1_32bit;

architecture Behavioral of mux4to1_32bit is
begin
    with sel select
        y <= d0 when "00",
             d1 when "01",
             d2 when "10",
             d3 when "11",
             (others => '0') when others;
end architecture Behavioral;