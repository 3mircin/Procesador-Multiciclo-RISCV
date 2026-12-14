library ieee;
use ieee.std_logic_1164.all;

entity conca is
    port (
        imm_31_25 : in  std_logic_vector(6 downto 0);  -- Entrada: INSTR(31 downto 25)
        imm_De    : in  std_logic_vector(4 downto 0);  -- Entrada: Salida del MUX de 5 bits
        imm_fin   : out std_logic_vector(11 downto 0)  -- Salida: Inmediato de 12 bits hacia Sign Extend
    );
end entity conca;

architecture Behavioral of conca is
begin

    -- Concatenación limpia usando el operador '&'
    -- Coloca los 7 bits superiores a la izquierda y los 5 del MUX a la derecha
    imm_fin <= imm_31_25 & imm_De;

end architecture Behavioral;