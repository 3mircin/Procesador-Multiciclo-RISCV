library ieee;
use ieee.std_logic_1164.all;

entity sign_extension is
    port (
        imm12   : in  std_logic_vector(11 downto 0); -- Entrada: INSTR(31 downto 20)
        imm_ext : out std_logic_vector(31 downto 0)  -- Salida: Inmediato extendido a 32 bits
    );
end entity sign_extension;

architecture Behavioral of sign_extension is
begin

    -- Toma el bit de signo imm12(11) y lo replica en las posiciones 31 a 12,
    -- concatenándolo con los 12 bits originales de imm12.
    imm_ext <= (31 downto 12 => imm12(11)) & imm12;

end architecture Behavioral;