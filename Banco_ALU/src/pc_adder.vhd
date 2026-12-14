library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pc_adder is
    port (
        pc_in     : in  std_logic_vector(31 downto 0); -- Dirección actual del PC
        increment : in  std_logic_vector(31 downto 0); -- Salida del MUX (4 o offset de salto)
        next_pc   : out std_logic_vector(31 downto 0)  -- Resultado hacia la entrada del PC
    );
end entity pc_adder;

architecture Behavioral of pc_adder is
begin

    -- Suma de 32 bits utilizando ieee.numeric_std
    next_pc <= std_logic_vector(unsigned(pc_in) + unsigned(increment));

end architecture Behavioral;