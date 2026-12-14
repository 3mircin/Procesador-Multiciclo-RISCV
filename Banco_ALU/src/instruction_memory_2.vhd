library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity instruction_memory_2 is
    port (
        addr : in  std_logic_vector(31 downto 0); -- Dirección proveniente del PC
        data : out std_logic_vector(31 downto 0)  -- Instrucción entregada al procesador
    );
end entity instruction_memory_2;

architecture Behavioral of instruction_memory_2 is

    type rom_type is array (0 to 31) of std_logic_vector(31 downto 0);
    
    constant ROM : rom_type := (
        -- --- INICIALIZACIÓN ---
        --0  => x"00002503", -- LW   x10, 0(x0)     : Carga n desde RAM[0] en x10
        0  => x"7d000513", --ADDI X10,X10,2000
		1  => x"7d000513", --ADDI X10,X10,2000
		2  => x"3e800513", --ADDI X10,X10,1000
		3  => x"00000593", -- ADDI x11, x0, 0     : x11 = 0 (Contador de iteraciones)
        4  => x"00100613", -- ADDI x12, x0, 1     : x12 = 1 (Constante de paro n == 1)

        -- --- BUCLE PRINCIPAL ---
        5  => x"02c50463", -- bucle: BEQ x10, x12, fin (Si n == 1, salta a la línea 13)
        6  => x"00157713", --        ANDI x14, x10, 1  (x14 = n & 1, evalúa paridad)
        7  => x"00071663", --        BNE  x14, x0, impar (Si es impar, salta a la línea 8)

        -- --- CASO PAR (n = n / 2) ---
        8  => x"00155513", -- par:   SRLI x10, x10, 1  (x10 = x10 / 2)
        9  => x"00000863", --        BEQ  x0, x0, paso (Salto incondicional a 'paso' en línea 11)

        -- --- CASO IMPAR (n = 3n + 1) ---
        10  => x"00151793", -- impar: SLLI x15, x10, 1  (x15 = 2n)
        11  => x"00f50533", --        ADD  x10, x10, x15 (x10 = n + 2n = 3n)
        12 => x"00150513", --        ADDI x10, x10, 1  (x10 = 3n + 1)

        -- --- PASO DE ITERACIÓN ---
        13 => x"00158593", -- paso:  ADDI x11, x11, 1  (Incrementa el contador de iteraciones)
        14 => x"fc000ee3", --        BEQ  x0, x0, bucle (Regresa a la línea 3: bucle)

        -- --- GUARDADO Y FIN ---
        15 => x"00b02623", -- fin:   SW   x11, 12(x0)  : Guarda el contador (x11) en RAM[3]
        16 => x"00000063", --        BEQ  x0, x0, fin  : Bucle infinito final

        others => (others => '0')
    );

begin
    process(addr)
        variable index : integer;
    begin
        index := to_integer(unsigned(addr(6 downto 2)));
        if index >= 0 and index < 32 then
            data <= ROM(index);
        else
            data <= (others => '0');
        end if;
    end process;

end architecture Behavioral;