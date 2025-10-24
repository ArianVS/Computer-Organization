module top_level(
  input wire clk,
  input wire rst_n,
  input wire [9:0] sw,
  output wire [6:0] display1,
  output wire [6:0] display2,
  output wire [6:0] display3,
  output wire [6:0] display4,
  output wire [6:0] display5,
  output wire [6:0] display6,
  output wire [7:0] leds
);

  wire [31:0] address;
  wire [31:0] RUrs1;
  wire [31:0] RUrs2;
  wire [4:0] rs1;
  wire [4:0] rs2;
  wire [4:0] rd;
  wire [31:0] ALURes;
  wire [31:0] DataWr;
  wire [31:0] DMDataout;
  wire [31:0] Instruction;
  wire [6:0] opcode;
  wire [2:0] funct3;
  wire [6:0] funct7;
  wire [3:0] AluOp;
  wire [24:0] imm_range;
  wire [31:0] imm;
  wire [2:0] IMMSrc;
  wire [31:0] MUXB_out;
  wire [31:0] MUXA_out;
  wire [31:0] actual_next_pc;
  wire [31:0] next_pc;
  wire [1:0] RUDataWrSrc;
  wire [2:0] DMCtrl;
  wire [4:0] BrOp;
  wire BUOut;
  wire DMWr;
  wire RuWr;
  wire ALUBSrc;
  wire ALUASrc;
  
  wire [31:0] Bin;
  
  assign Instruction = {funct7,rs2,rs1,funct3,rd,opcode};
  assign imm_range = {funct7,rs2,rs1,funct3,rd};
  
  adder sum_unit (
        .A(address),
        .B(32'd4),
        .S(actual_next_pc)
    );

  program_counter pc_unit (
        .PC(address),
        .PCin(next_pc),
        .clk(clk),
        .rst_n(rst_n)
    );

	register_unit RU_inst(
	.rs1(rs1),
	.rs2(rs2),
	.rd(rd),
	.datawr(DataWr),
	.wr(RuWr),
	.clk(clk),
	.datars1(RUrs1),
	.datars2(RUrs2)
	);
	

	arithmetic_logic_unit ALU_inst(
	.A(RUrs1),
	.B(MUXB_out),
	.OP(AluOp),
	.Res(ALURes)
	);
	
	instruction_memory IM_inst(
	.Address(address),
	.Instruction(Instruction) 
);

	control_unit CU_inst(
	.opcode(opcode),
	.funct3(funct3),
	.funct7(funct7),
	.ALUop(AluOp),
	.immsrc(IMMSrc),
	.RUWr(RuWr),
	.ALUASrc(ALUASrc),
	.ALUBSrc(ALUBSrc),
	.RUDataWrSrc(RUDataWrSrc),
	.DMCtrl(DMCtrl),
	.DMWR(DMWr),
	.BrOp(BrOp)
	);
	
	immediate_generator imm_inst(
	.imm_range(imm_range),
	.ImmSrc(IMMSrc),
	.imm(imm)
	);
	
	data_memory DM_inst(
	.Address(ALURes),
	.Data (RUrs2),
	.DMWR (DMWr),
	.DMCtrl (DMCtrl),
	.DataOut (DMDataout)
);

	multiplexer muxa(
	.A(RUrs1),
	.B(address),
	.Src(ALUASrc),
	.MuxOut(MUXA_out)
	);
	
	multiplexer muxb(
	.A(RUrs2),
	.B(imm),
	.Src(ALUBSrc),
	.MuxOut(MUXB_out)
	);
	
	multiplexer muxNextPC(
	.A(actual_next_pc),
	.B(ALURes),
	.Src(BUOut),
	.MuxOut(next_pc)
	);
	
	multiplexer_3in mux_3(
	.A(ALURes),
	.B(DMDataout),
	.C(actual_next_pc),
	.RUDataWrSrc(RUDataWrSrc),
	.Datard(DataWr)
	);
	
	branch_unit BrU_inst(
	.BU_A(RUrs1),
	.BU_B(RUrs2),
	.BrOp(BrOp),
	.BUOut(BUOut)
	);
	
	always @(*) begin
		case(sw)
			10'd0: Bin = address;					//PC
			10'd1: Bin = RUrs1;						//Rs1 output from RU
			10'd2: Bin = RUrs2;						//Rs2 output from RU
			10'd3: Bin = {27'd0 ,rs1};				//Rs1 address	
			10'd4: Bin = {27'd0 ,rs2};				//Rs2 address
			10'd5: Bin = {27'd0 ,rd};				//rd address
			10'd6: Bin = ALURes;						//Output from ALU
			10'd7: Bin = DataWr;						//Data to write in rd
			10'd8: Bin = DMDataout;					//Data output from DM
			10'd9: Bin = Instruction;				//Instruction from instruction memory
			10'd10: Bin = {25'd0 ,opcode};		//Opcode
			10'd11: Bin = {29'd0 ,funct3};		//funct3
			10'd12: Bin = {25'd0 ,funct7};		//funct7
			10'd13: Bin = {28'd0 ,AluOp};			//ALU option	
			10'd14: Bin = {7'd0 ,imm_range};		//Range where could be an immediate
			10'd15: Bin = imm;						//Immediate
			10'd16: Bin = {29'd0 ,IMMSrc};		//Number that says wich type of immediate it is
			10'd17: Bin = MUXB_out;					//Output from Mux b
			10'd18: Bin = next_pc;					//Next PC after the mux
			10'd19: Bin = {30'd0 ,RUDataWrSrc};	//Number that change 3in mux output
			10'd20: Bin = {29'd0 ,DMCtrl};		//Number that says wich type of data will be load or store
			10'd21: Bin = {31'd0 ,DMWr};			//Signal that says if the data will be store or not in the DM
			10'd22: Bin = {31'd0 ,RuWr};			//Signal that says if the data will be store or not in the register unit
			10'd23: Bin = {31'd0 ,ALUBSrc};		//Signal that says if the ALU B input is an immediate or a register data
			10'd24: Bin = actual_next_pc;			//Next PC before the mux
			10'd25: Bin = MUXA_out;					//Output from Mux a
			10'd26: Bin = {31'd0 ,ALUASrc};		//Signal that says if the ALU A input is an immediate or a register data
			10'd27: Bin = {27'd0 ,BrOp};			//Number that says wich type of branch instruction will be processed
			10'd28: Bin = {31'd0 ,BUOut};			//Output from branch unit
			endcase
		end
				
				hexa hexa_display(
						.segmentos1(display1),
						.segmentos2(display2),
						.segmentos3(display3),
						.segmentos4(display4),
						.segmentos5(display5),
						.segmentos6(display6),
						.leds(leds),
						.binary(Bin)
					);

endmodule 