library ieee;
use ieee.std_logic_1164.all;

entity mux2to1_1bit is
    port (
        d0  : in  std_logic; -- Entrada 0: Resultado directo alu_res(0) (para BEQ)
        d1  : in  std_logic; -- Entrada 1: Resultado invertido NOT alu_res(0) (para BNE)
        sel : in  std_logic; -- Señal de control br_neg desde la Unidad de Control
        y   : out std_logic  -- Salida de 1 bit hacia la compuerta AND del salto
    );
end entity mux2to1_1bit;

architecture Behavioral of mux2to1_1bit is
begin

    -- Selección condicional del MUX de 1 bit
    y <= d1 when sel = '1' else d0;

end architecture Behavioral;