library ieee;
use ieee.std_logic_1164.all;

entity const_4_gen is
    port (
        const_4 : out std_logic_vector(31 downto 0)  -- Salida constante de 32 bits
    );
end entity const_4_gen;

architecture Behavioral of const_4_gen is
begin

    -- Asignación del valor 4 en hexadecimal de 32 bits (0x00000004)
    const_4 <= x"00000004";

end architecture Behavioral;