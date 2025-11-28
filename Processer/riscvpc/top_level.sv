module top_level(
    input clock,
    input wire clk,
    input wire rst_n,
    input wire [9:0] sw,
    output wire [6:0] display1,
    output wire [6:0] display2,
    output wire [6:0] display3,
    output wire [6:0] display4,
    output wire [6:0] display5,
    output wire [6:0] display6,
    output wire [7:0] leds,
    output reg [7:0] vga_red,
    output reg [7:0] vga_green,
    output reg [7:0] vga_blue,
    output vga_hsync,
    output vga_vsync,
    output vga_clock
);

    // ===========================
    // Internal wire declarations
    // ===========================
    wire [31:0] address;
    wire [31:0] RUrs1;
    wire [31:0] RUrs2;

    // Exposed memories from submodules
    wire [31:0] IM_memory;
    wire [29:0] address_instruction;
    wire [7:0]  DM_Memory;
    wire [31:0] address_DM;
    wire [31:0] RU_Registers;
    wire [4:0]  address_RU;

    wire [4:0]  rs1;
    wire [4:0]  rs2;
    wire [4:0]  rd;

    wire [31:0] ALURes;
    wire [31:0] DataWr;
    wire [31:0] DMDataout;
    wire [31:0] Instruction;

    wire [6:0]  opcode;
    wire [2:0]  funct3;
    wire [6:0]  funct7;
    wire [3:0]  AluOp;

    wire [24:0] imm_range;
    wire [31:0] imm;
    wire [2:0]  IMMSrc;

    wire [31:0] MUXB_out;
    wire [31:0] MUXA_out;
    wire [31:0] actual_next_pc;
    wire [31:0] next_pc;

    wire [1:0]  RUDataWrSrc;
    wire [2:0]  DMCtrl;
    wire [4:0]  BrOp;
    wire        BUOut;
    wire        DMWr;
    wire        RuWr;
    wire        ALUBSrc;
    wire        ALUASrc;
	 wire			 Break;

    reg [31:0] Bin;

    // ===========================
    // Instruction field decoding
    // ===========================
    assign {funct7, rs2, rs1, funct3, rd, opcode} = Instruction;
    assign imm_range = {funct7, rs2, rs1, funct3, rd};

    // ===========================
    // Module instantiations
    // ===========================

    adder sum_unit (
        .A(address),
        .B(32'd4),
        .S(actual_next_pc)
    );

    program_counter pc_unit (
        .PC(address),
        .PCin(next_pc),
        .clk(clk),
        .rst_n(rst_n),
		  .Break(Break)
    );

    register_unit RU_inst (
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .datawr(DataWr),
        .wr(RuWr),
        .clk(clk),
        .datars1(RUrs1),
        .datars2(RUrs2),
        .address_Register_show(address_RU),
        .Register_show(RU_Registers)
    );

    arithmetic_logic_unit ALU_inst (
        .A(MUXA_out),
        .B(MUXB_out),
        .OP(AluOp),
        .Res(ALURes)
    );

    instruction_memory IM_inst (
        .Address(address),
        .address_instruction_show(address_instruction),
        .Instruction(Instruction),
        .Instruction_show(IM_memory)
    );

    control_unit CU_inst (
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
        .BrOp(BrOp),
		  .Break(Break)
    );

    immediate_generator imm_inst (
        .imm_range(imm_range),
        .ImmSrc(IMMSrc),
        .imm(imm)
    );

    data_memory DM_inst (
		  .clk(clk),
        .Address(ALURes),
        .Data(RUrs2),
        .DMWR(DMWr),
		  .DMCtrl(DMCtrl),
        .DataOut(DMDataout),
        .address_Data_show(address_DM),
        .Data_show(DM_Memory)
    );

    multiplexer muxa (
        .A(RUrs1),
        .B(address),
        .Src(ALUASrc),
        .MuxOut(MUXA_out)
    );

    multiplexer muxb (
        .A(RUrs2),
        .B(imm),
        .Src(ALUBSrc),
        .MuxOut(MUXB_out)
    );

    multiplexer muxNextPC (
        .A(actual_next_pc),
        .B(ALURes),
        .Src(BUOut),
        .MuxOut(next_pc)
    );

    multiplexer_3in mux_3 (
        .A(ALURes),
        .B(DMDataout),
        .C(actual_next_pc),
        .RUDataWrSrc(RUDataWrSrc),
        .Datard(DataWr)
    );

    branch_unit BrU_inst (
        .BU_A(RUrs1),
        .BU_B(RUrs2),
        .BrOp(BrOp),
        .BUOut(BUOut)
    );

    // ===========================
    // Display and VGA modules
    // ===========================
    hexa hexa_display (
        .segmentos1(display1),
        .segmentos2(display2),
        .segmentos3(display3),
        .segmentos4(display4),
        .segmentos5(display5),
        .segmentos6(display6),
        .leds(leds),
        .binary(Bin)
    );

    color color_inst (
        .clock(clock),                 // 50 MHz clock
        .sw0(sw[9]),                   // Reset
		  .register_show(RU_Registers),
		  .address_register(address_RU),
		  .instructions_show(IM_memory),
		  .address_instruction(address_instruction),
		  .memory_show(DM_Memory),
		  .address_memory(address_DM),
        .address(address),
        .RUrs1(RUrs1),
        .RUrs2(RUrs2),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .ALURes(ALURes),
        .DataWr(DataWr),
        .DMDataout(DMDataout),
        .Instruction(Instruction),
        .AluOp(AluOp),
        .imm(imm),
        .IMMSrc(IMMSrc),
        .MUXB_out(MUXB_out),
        .MUXA_out(MUXA_out),
        .next_pc(next_pc),
        .RUDataWrSrc(RUDataWrSrc),
        .DMCtrl(DMCtrl),
        .BrOp(BrOp),
        .BUOut(BUOut),
        .DMWr(DMWr),
        .RuWr(RuWr),
        .ALUBSrc(ALUBSrc),
        .ALUASrc(ALUASrc),
		  .Break(Break),
        .vga_red(vga_red),
        .vga_green(vga_green),
        .vga_blue(vga_blue),
        .vga_hsync(vga_hsync),
        .vga_vsync(vga_vsync),
        .vga_clock(vga_clock)
    );

endmodule
