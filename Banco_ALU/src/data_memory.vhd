library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity data_memory is
    port (
        clk        : in  std_logic;
        mem_write  : in  std_logic;                       -- Habilitador de escritura (wem)
        address    : in  std_logic_vector(31 downto 0); -- Salida ALU_Result
        write_data : in  std_logic_vector(31 downto 0); -- Dato a guardar (do2)
        read_data  : out std_logic_vector(31 downto 0)  -- Dato leído hacia el MUX final
    );
end entity data_memory;

architecture Behavioral of data_memory is

    -- Definición de la memoria RAM de 32 palabras (índices 0 a 31)
    type ram_type is array (0 to 31) of std_logic_vector(31 downto 0);
    
    -- Inicialización con el dato 30 (0x0000001E) en la posición 0 y ceros en las demás
    signal RAM : ram_type := (
		0      => x"0000001E", -- Posición 0: Valor 30 en decimal
		1      => x"0000000F",-- Posicion 1: valor de 15
        others => (others => '0')
    );

begin

    ------------------------------------------------------------------
    -- Lógica de Lectura Combinacional (PROTEGIDA)
    -- Mapea address(6 downto 2) -> 5 bits = rango 0 a 31
    ------------------------------------------------------------------
    process(address, RAM)
        variable index : integer;
    begin
        index := to_integer(unsigned(address(6 downto 2)));
        
        -- Si el índice está dentro de los límites de la RAM, lee la memoria.
        -- Si no (como durante un BEQ o ADD con resultados arbitrarios), entrega ceros.
        if index >= 0 and index < 32 then
            read_data <= RAM(index);
        else
            read_data <= (others => '0');
        end if;
    end process;

    ------------------------------------------------------------------
    -- Lógica de Escritura Síncrona (al flanco de reloj)
    ------------------------------------------------------------------
    process(clk)
        variable index : integer;
    begin
        if rising_edge(clk) then
            if mem_write = '1' then
                index := to_integer(unsigned(address(6 downto 2)));
                if index >= 0 and index < 32 then
                    RAM(index) <= write_data;
                end if;
            end if;
        end if;
    end process;

end architecture Behavioral;