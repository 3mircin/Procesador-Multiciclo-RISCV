library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity memoria_unificada is
    port (
        clk        : in  std_logic;
        IorD       : in  std_logic;                     -- '0' = Fetch (0..199), '1' = Datos (200..399)
        mem_write  : in  std_logic;                     -- Habilitación de escritura
        address    : in  std_logic_vector(31 downto 0); -- Dirección en bytes desde PC o ALUOut
        write_data : in  std_logic_vector(31 downto 0); -- Dato proveniente del registro B
        mem_data   : out std_logic_vector(31 downto 0)  -- Salida única hacia IR y MDR
    );
end entity memoria_unificada;

architecture Behavioral of memoria_unificada is

    -- Arreglo único de 400 localidades de 32 bits:
    -- Índices 0   a 199 -> Segmento de Instrucciones (200 palabras)
    -- Índices 200 a 399 -> Segmento de Datos         (200 palabras)
    type mem_array is array (0 to 399) of std_logic_vector(31 downto 0);

    signal MEM : mem_array := (
        ----------------------------------------------------------------
        -- SECCIÓN DE INSTRUCCIONES (Localidades 0 a 199)
        ----------------------------------------------------------------
		0  => x"00b00513", --              ADDI  x10, x0, 11      (C línea 1)
        1  => x"00c00593", --              ADDI  x11, x0, 12      (C línea 2)
        2  => x"01600613", --              ADDI  x12, x0, 22      (C línea 3)
        3  => x"01900693", --              ADDI  x13, x0, 25      (C línea 4)
        4  => x"02200713", --              ADDI  x14, x0, 34      (C línea 5)
        5  => x"04000793", --              ADDI  x15, x0, 64      (C línea 6)
        6  => x"05a00813", --              ADDI  x16, x0, 90      (C línea 7)
        7  => x"00700893", --              ADDI  x17, x0, 7       (C línea 8)
        8  => x"01900913", --              ADDI  x18, x0, 25      (C línea 9)
        9  => x"00000993", --              ADDI  x19, x0, 0       (C línea 10)
        10 => x"00600a13", --              ADDI  x20, x0, 6       (C línea 11)
        11 => x"00000a93", --              ADDI  x21, x0, 0       (C línea 12)
        12 => x"00000b13", --              ADDI  x22, x0, 0       (C línea 13)
        13 => x"fff00b93", --              ADDI  x23, x0, -1      (C línea 14)
        14 => x"093a4663", -- mientras_0:  BLT   x20, x19, finmientras_0 (C línea 16)
        15 => x"fff00293", --              ADDI  x5, x0, -1       (C línea 17)
        16 => x"065b9a63", --              BNE   x23, x5, finsi_1 (C línea 17)
        17 => x"014982b3", --              ADD   x5, x19, x20     (C línea 18)
        18 => x"4012da93", --              SRAI  x21, x5, 1       (C línea 18)
        19 => x"000a9463", --              BNE   x21, x0, finsi_2 (C línea 20)
        20 => x"00050b13", --              ADDI  x22, x10, 0      (C línea 21)
        21 => x"00100293", -- finsi_2:     ADDI  x5, x0, 1        (C línea 23)
        22 => x"005a9463", --              BNE   x21, x5, finsi_3 (C línea 23)
        23 => x"00058b13", --              ADDI  x22, x11, 0      (C línea 24)
        24 => x"00200293", -- finsi_3:     ADDI  x5, x0, 2        (C línea 26)
        25 => x"005a9463", --              BNE   x21, x5, finsi_4 (C línea 26)
        26 => x"00060b13", --              ADDI  x22, x12, 0      (C línea 27)
        27 => x"00300293", -- finsi_4:     ADDI  x5, x0, 3        (C línea 29)
        28 => x"005a9463", --              BNE   x21, x5, finsi_5 (C línea 29)
        29 => x"00068b13", --              ADDI  x22, x13, 0      (C línea 30)
        30 => x"00400293", -- finsi_5:     ADDI  x5, x0, 4        (C línea 32)
        31 => x"005a9463", --              BNE   x21, x5, finsi_6 (C línea 32)
        32 => x"00070b13", --              ADDI  x22, x14, 0      (C línea 33)
        33 => x"00500293", -- finsi_6:     ADDI  x5, x0, 5        (C línea 35)
        34 => x"005a9463", --              BNE   x21, x5, finsi_7 (C línea 35)
        35 => x"00078b13", --              ADDI  x22, x15, 0      (C línea 36)
        36 => x"00600293", -- finsi_7:     ADDI  x5, x0, 6        (C línea 38)
        37 => x"005a9463", --              BNE   x21, x5, finsi_8 (C línea 38)
        38 => x"00080b13", --              ADDI  x22, x16, 0      (C línea 39)
        39 => x"012b1463", -- finsi_8:     BNE   x22, x18, finsi_9 (C línea 42)
        40 => x"000a8b93", --              ADDI  x23, x21, 0      (C línea 43)
        41 => x"012b5463", -- finsi_9:     BGE   x22, x18, finsi_10 (C línea 45)
        42 => x"001a8993", --              ADDI  x19, x21, 1      (C línea 46)
        43 => x"01695463", -- finsi_10:    BGE   x18, x22, finsi_11 (C línea 48)
        44 => x"fffa8a13", --              ADDI  x20, x21, -1     (C línea 49)
        45 => x"fff00293", -- finsi_1:     ADDI  x5, x0, -1       (C línea 53)
        46 => x"005b8463", --              BEQ   x23, x5, finsi_12 (C línea 53)
        47 => x"001a0993", --              ADDI  x19, x20, 1      (C línea 54)
        48 => x"f6000ce3", -- finsi_12:    BEQ   x0, x0, mientras_0 (Regresa al inicio de mientras_0 · C línea 16)
        49 => x"32a02023", -- finmientras_0: SW    x10, 800(x0)     (Guarda 'a0' (x10) en MEM(200))
        50 => x"32b02223", --              SW    x11, 804(x0)     (Guarda 'a1' (x11) en MEM(201))
        51 => x"32c02423", --              SW    x12, 808(x0)     (Guarda 'a2' (x12) en MEM(202))
        52 => x"32d02623", --              SW    x13, 812(x0)     (Guarda 'a3' (x13) en MEM(203))
        53 => x"32e02823", --              SW    x14, 816(x0)     (Guarda 'a4' (x14) en MEM(204))
        54 => x"32f02a23", --              SW    x15, 820(x0)     (Guarda 'a5' (x15) en MEM(205))
        55 => x"33002c23", --              SW    x16, 824(x0)     (Guarda 'a6' (x16) en MEM(206))
        56 => x"33102e23", --              SW    x17, 828(x0)     (Guarda 'n' (x17) en MEM(207))
        57 => x"35202023", --              SW    x18, 832(x0)     (Guarda 'objetivo' (x18) en MEM(208))
        58 => x"35302223", --              SW    x19, 836(x0)     (Guarda 'izquierda' (x19) en MEM(209))
        59 => x"35402423", --              SW    x20, 840(x0)     (Guarda 'derecha' (x20) en MEM(210))
        60 => x"35502623", --              SW    x21, 844(x0)     (Guarda 'medio' (x21) en MEM(211))
        61 => x"35602823", --              SW    x22, 848(x0)     (Guarda 'valor_medio' (x22) en MEM(212))
        62 => x"35702a23", --              SW    x23, 852(x0)     (Guarda 'encontrado' (x23) en MEM(213))
        63 => x"00000063", -- fin:         BEQ   x0, x0, fin      (Ciclo de fin (detiene el procesador))
        others => (others => '0')
    );

begin

    --------------------------------------------------------------------
    -- Lectura combinacional mapeada con protección de segmento
    --------------------------------------------------------------------
    process(address, IorD, MEM)
        variable index : integer;
    begin
        -- Extraemos 9 bits (address / 4) -> rango 0 a 511
        index := to_integer(unsigned(address(10 downto 2)));

        if IorD = '0' then
            -- Modo Fetch: solo permite leer del segmento de instrucciones (0..199)
            if index >= 0 and index <= 199 then
                mem_data <= MEM(index);
            else
                mem_data <= (others => '0');
            end if;
        else
            -- Modo Datos: solo permite leer del segmento de datos (200..399)
            if index >= 200 and index <= 399 then
                mem_data <= MEM(index);
            else
                mem_data <= (others => '0');
            end if;
        end if;
    end process;

    --------------------------------------------------------------------
    -- Escritura síncrona protegida (solo permite escribir en 200..399)
    --------------------------------------------------------------------
    process(clk)
        variable index : integer;
    begin
        if rising_edge(clk) then
            if mem_write = '1' and IorD = '1' then
                index := to_integer(unsigned(address(10 downto 2)));
                -- Protege las localidades 0..199 contra sobrescritura de código
                if index >= 200 and index <= 399 then
                    MEM(index) <= write_data;
                end if;
            end if;
        end if;
    end process;

end architecture Behavioral;