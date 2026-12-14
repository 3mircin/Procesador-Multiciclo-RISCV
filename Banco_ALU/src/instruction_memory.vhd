library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity instruction_memory is
    port (
        addr : in  std_logic_vector(31 downto 0); -- Dirección proveniente del PC
        data : out std_logic_vector(31 downto 0)  -- Instrucción enviada al Datapath (INSTRU)
    );
end entity instruction_memory;

architecture rtl of instruction_memory is

    -- Definición de la ROM (16 palabras de 32 bits)
    type rom_type is array (0 to 15) of std_logic_vector(31 downto 0);
    
 
    -- PROGRAMA DE FIBONACCI
    -- Calcula el n-ésimo término de Fibonacci (ejemplo con n = 5).
    -- El resultado final se guarda en el registro x10 (a0).
    ------------------------------------------------------------------
    constant ROM : rom_type := (
        0  => x"00002503", -- LW X10, 0(X0)    (Establece n = CON EL VALOR DE PRIMER CAMPO DE LA MEMORIA)
        1  => x"00000593", -- ADDI x11, x0, 0    (x11 = 0, F_0)
        2  => x"00100613", -- ADDI x12, x0, 1    (x12 = 1, F_1)
        3  => x"00200693", -- ADDI x13, x0, 2    (x13 = 2, Iterador inicial)
        
        -- Inicio del Bucle
        4  => x"00c58733", -- bucle: ADD x14, x11, x12 (x14 = x11 + x12)
        5  => x"00c005b3", --        ADD x11, x0, x12  (x11 = x12)
        6  => x"00e00633", --        ADD x12, x0, x14  (x12 = x14)
        7  => x"00168693", --        ADDI x13, x13, 1  (Incrementa iterador)
        8  => x"00d527b3", --        SLT  x15, x10, x13 (x15 = 1 si n < iterador)
        9  => x"fe0786e3", --        BEQ  x15, x0, bucle (Si x15 == 0, repite bucle)
        
        -- Fin del Programa
        10 => x"00e00533", -- fin:   ADD  x10, x0, x14 (Guarda el resultado final en x10)
		11 => x"00E02423", -- SW x14, 8(x0)
        12 => x"00000063", --        BEQ  x0, x0, 0    (Bucle infinito de fin de programa)
        
        others => (others => '0')
    );

begin

    ------------------------------------------------------------------
    -- Lógica de lectura combinacional
    -- Mapea las direcciones de bytes enviadas por el PC a palabras (PC / 4)
    ------------------------------------------------------------------
    process(addr)
        variable index : integer;
    begin
        index := to_integer(unsigned(addr(5 downto 2)));
        if index < 16 then
            data <= ROM(index);
        else
            data <= (others => '0');
        end if;
    end process;

end architecture rtl;