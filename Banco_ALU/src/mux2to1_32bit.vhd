library ieee;
use ieee.std_logic_1164.all;

entity mux2to1_32bit is
    port (
        sel : in  std_logic;                     -- Selecciona la fuente (alu_src)
        d0  : in  std_logic_vector(31 downto 0); -- Dato del Banco de Registros (do2 / rs2)
        d1  : in  std_logic_vector(31 downto 0); -- Dato Inmediato Extendido (imm_ext)
        y   : out std_logic_vector(31 downto 0)  -- Salida hacia la entrada B de la ALU
    );
end entity mux2to1_32bit;

architecture Behavioral of mux2to1_32bit is
begin

    -- Cuando sel = '0', pasa do2 (Tipo R)
    -- Cuando sel = '1', pasa imm_ext (Tipo I)
    y <= d0 when sel = '0' else d1;

end architecture Behavioral;