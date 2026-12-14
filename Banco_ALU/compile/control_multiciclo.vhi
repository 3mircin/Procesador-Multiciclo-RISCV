component control_multiciclo
	port (
		clk: in STD_LOGIC;
		funct3: in STD_LOGIC_VECTOR (2 downto 0);
		funct7: in STD_LOGIC_VECTOR (6 downto 0);
		opcode: in STD_LOGIC_VECTOR (6 downto 0);
		reset: in STD_LOGIC;
		alu_control: out STD_LOGIC_VECTOR (3 downto 0);
		alu_src_a: out STD_LOGIC;
		alu_src_b: out STD_LOGIC_VECTOR (1 downto 0);
		br_neg: out STD_LOGIC;
		i_or_d: out STD_LOGIC;
		imm_src: out STD_LOGIC;
		ir_write: out STD_LOGIC;
		mem_write: out STD_LOGIC;
		pc_source: out STD_LOGIC;
		pc_write: out STD_LOGIC;
		pc_write_cond: out STD_LOGIC;
		reg_write: out STD_LOGIC;
		result_src: out STD_LOGIC);
end component;


instance_name : control_multiciclo
( alu_control => ,
  alu_src_a => ,
  alu_src_b => ,
  br_neg => ,
  clk => ,
  funct3 => ,
  funct7 => ,
  i_or_d => ,
  imm_src => ,
  ir_write => ,
  mem_write => ,
  opcode => ,
  pc_source => ,
  pc_write => ,
  pc_write_cond => ,
  reg_write => ,
  reset => ,
  result_src => );
