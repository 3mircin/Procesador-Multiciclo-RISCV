library ieee;
use ieee.std_logic_1164.all;

entity mux2to1_5bit is
    port (
        d0  : in  std_logic_vector(4 downto 0); -- Entrada 0: INSTRU(24 downto 20) para Tipo I/L
        d1  : in  std_logic_vector(4 downto 0); -- Entrada 1: INSTRU(11 downto 7) para Tipo S
        sel : in  std_logic;                    -- Señal de control imm_src desde el decoder
        y   : out std_logic_vector(4 downto 0)  -- Salida de 5 bits hacia la concatenación
    );
end entity mux2to1_5bit;

architecture Behavioral of mux2to1_5bit is
begin

    -- Conmutación del MUX de 5 bits
    y <= d1 when sel = '1' else d0;

end architecture Behavioral;