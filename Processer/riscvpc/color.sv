//======================================================
// Module: color
// Description:
//   Handles VGA display and data visualization for CPU signals.
//   This module connects several submodules: clock generator,
//   VGA controller, font renderer, and translators for PC display.
//======================================================

module color (
    input clock,                  // 50 MHz system clock
    input sw0,                    // Reset signal
	 input [8:0] sw,

    // CPU/Register interface
    input  [31:0] register_show,
    output reg [6:0]  address_register,
    input  [31:0] instructions_show,
    output reg [29:0] address_instruction,
    input  [7:0]  memory_show,
    output reg [31:0] address_memory,
    input  [31:0] address,
    input  [31:0] RUrs1,
    input  [31:0] RUrs2,
    input  [4:0]  rs1,
    input  [4:0]  rs2,
    input  [4:0]  rd,
    input  [31:0] ALURes,
    input  [31:0] DataWr,
    input  [31:0] DMDataout,
    input  [31:0] Instruction,
    input  [3:0]  AluOp,
    input  [31:0] imm,
    input  [2:0]  IMMSrc,
    input  [31:0] MUXB_out,
    input  [31:0] MUXA_out,
    input  [31:0] next_pc,
    input  [1:0]  RUDataWrSrc,
    input  [2:0]  DMCtrl,
    input  [4:0]  BrOp,
    input         BUOut,
    input         DMWr,
    input         RuWr,
    input         ALUBSrc,
    input         ALUASrc,
	 input			Break,

    // VGA outputs
    output reg [7:0] vga_red,
    output reg [7:0] vga_green,
    output reg [7:0] vga_blue,
    output            vga_hsync,
    output            vga_vsync,
    output            vga_clock
);

    //======================================================
    // Convert each 4-bit nibble to ASCII code
    //======================================================
    wire [7:0] PC [7:0];
	 
    translator PC0 (
        .number(address[31:28]),
        .ascii(PC[0])
    );

    translator PC1 (
        .number(address[27:24]),
        .ascii(PC[1])
    );

    translator PC2 (
        .number(address[23:20]),
        .ascii(PC[2])
    );

    translator PC3 (
        .number(address[19:16]),
        .ascii(PC[3])
    );

    translator PC4 (
        .number(address[15:12]),
        .ascii(PC[4])
    );

    translator PC5 (
        .number(address[11:8]),
        .ascii(PC[5])
    );

    translator PC6 (
        .number(address[7:4]),
        .ascii(PC[6])
    );

    translator PC7 (
        .number(address[3:0]),
        .ascii(PC[7])
    );
	 
	 wire [7:0] DATARS1 [7:0];
	 
	 translator DATARS1_0 (
        .number(RUrs1[31:28]),
        .ascii(DATARS1[0])
    );

    translator DATARS1_1 (
        .number(RUrs1[27:24]),
        .ascii(DATARS1[1])
    );

    translator DATARS1_2 (
        .number(RUrs1[23:20]),
        .ascii(DATARS1[2])
    );

    translator DATARS1_3 (
        .number(RUrs1[19:16]),
        .ascii(DATARS1[3])
    );

    translator DATARS1_4 (
        .number(RUrs1[15:12]),
        .ascii(DATARS1[4])
    );

    translator DATARS1_5 (
        .number(RUrs1[11:8]),
        .ascii(DATARS1[5])
    );

    translator DATARS1_6 (
        .number(RUrs1[7:4]),
        .ascii(DATARS1[6])
    );

    translator DATARS1_7 (
        .number(RUrs1[3:0]),
        .ascii(DATARS1[7])
    );
	 
	 wire [7:0] DATARS2 [7:0];
	 
	 translator DATARS2_0 (
        .number(RUrs2[31:28]),
        .ascii(DATARS2[0])
    );

    translator DATARS2_1 (
        .number(RUrs2[27:24]),
        .ascii(DATARS2[1])
    );

    translator DATARS2_2 (
        .number(RUrs2[23:20]),
        .ascii(DATARS2[2])
    );

    translator DATARS2_3 (
        .number(RUrs2[19:16]),
        .ascii(DATARS2[3])
    );

    translator DATARS2_4 (
        .number(RUrs2[15:12]),
        .ascii(DATARS2[4])
    );

    translator DATARS2_5 (
        .number(RUrs2[11:8]),
        .ascii(DATARS2[5])
    );

    translator DATARS2_6 (
        .number(RUrs2[7:4]),
        .ascii(DATARS2[6])
    );

    translator DATARS2_7 (
        .number(RUrs2[3:0]),
        .ascii(DATARS2[7])
    );
	 
	 wire [7:0] RS1 [1:0];
	 
	 translator RS1_0 (
			.number(rs1[4]),
			.ascii(RS1[0])
	);
	
	 translator RS1_1 (
			.number(rs1[3:0]),
			.ascii(RS1[1])
	);
	
	 wire [7:0] RS2 [1:0];
	
	translator RS2_0 (
			.number(rs2[4]),
			.ascii(RS2[0])
	);
	
	 translator RS2_1 (
			.number(rs2[3:0]),
			.ascii(RS2[1])
	);
	
	 wire [7:0] RD [1:0];
	
	translator RD_0 (
			.number(rd[4]),
			.ascii(RD[0])
	);
	
	 translator RD_1 (
			.number(rd[3:0]),
			.ascii(RD[1])
	);
	
	 wire [7:0] ALURES [7:0];
	
	translator ALURES0 (
        .number(ALURes[31:28]),
        .ascii(ALURES[0])
    );

    translator ALURES1 (
        .number(ALURes[27:24]),
        .ascii(ALURES[1])
    );

    translator ALURES2 (
        .number(ALURes[23:20]),
        .ascii(ALURES[2])
    );

    translator ALURES3 (
        .number(ALURes[19:16]),
        .ascii(ALURES[3])
    );

    translator ALURES4 (
        .number(ALURes[15:12]),
        .ascii(ALURES[4])
    );

    translator ALURES5 (
        .number(ALURes[11:8]),
        .ascii(ALURES[5])
    );

    translator ALURES6 (
        .number(ALURes[7:4]),
        .ascii(ALURES[6])
    );

    translator ALURES7 (
        .number(ALURes[3:0]),
        .ascii(ALURES[7])
    );
	 
	 wire [7:0] DATAWR [7:0];
	 	
	translator DATAWR0 (
        .number(DataWr[31:28]),
        .ascii(DATAWR[0])
    );

    translator DATAWR1 (
        .number(DataWr[27:24]),
        .ascii(DATAWR[1])
    );

    translator DATAWR2 (
        .number(DataWr[23:20]),
        .ascii(DATAWR[2])
    );

    translator DATAWR3 (
        .number(DataWr[19:16]),
        .ascii(DATAWR[3])
    );

    translator DATAWR4 (
        .number(DataWr[15:12]),
        .ascii(DATAWR[4])
    );

    translator DATAWR5 (
        .number(DataWr[11:8]),
        .ascii(DATAWR[5])
    );

    translator DATAWR6 (
        .number(DataWr[7:4]),
        .ascii(DATAWR[6])
    );

    translator DATAWR7 (
        .number(DataWr[3:0]),
        .ascii(DATAWR[7])
    );
	 
	 wire [7:0] DMDATAOUT [7:0];
	 
	 translator DMDATAOUT0 (
        .number(DMDataout[31:28]),
        .ascii(DMDATAOUT[0])
    );

    translator DMDATAOUT1 (
        .number(DMDataout[27:24]),
        .ascii(DMDATAOUT[1])
    );

    translator DMDATAOUT2 (
        .number(DMDataout[23:20]),
        .ascii(DMDATAOUT[2])
    );

    translator DMDATAOUT3 (
        .number(DMDataout[19:16]),
        .ascii(DMDATAOUT[3])
    );

    translator DMDATAOUT4 (
        .number(DMDataout[15:12]),
        .ascii(DMDATAOUT[4])
    );

    translator DMDATAOUT5 (
        .number(DMDataout[11:8]),
        .ascii(DMDATAOUT[5])
    );

    translator DMDATAOUT6 (
        .number(DMDataout[7:4]),
        .ascii(DMDATAOUT[6])
    );

    translator DMDATAOUT7 (
        .number(DMDataout[3:0]),
        .ascii(DMDATAOUT[7])
    );
	 
	 wire [7:0] INSTRUCTION [7:0];
	 
	 translator INSTRUCTION0 (
        .number(Instruction[31:28]),
        .ascii(INSTRUCTION[0])
    );

    translator INSTRUCTION1 (
        .number(Instruction[27:24]),
        .ascii(INSTRUCTION[1])
    );

    translator INSTRUCTION2 (
        .number(Instruction[23:20]),
        .ascii(INSTRUCTION[2])
    );

    translator INSTRUCTION3 (
        .number(Instruction[19:16]),
        .ascii(INSTRUCTION[3])
    );

    translator INSTRUCTION4 (
        .number(Instruction[15:12]),
        .ascii(INSTRUCTION[4])
    );

    translator INSTRUCTION5 (
        .number(Instruction[11:8]),
        .ascii(INSTRUCTION[5])
    );

    translator INSTRUCTION6 (
        .number(Instruction[7:4]),
        .ascii(INSTRUCTION[6])
    );

    translator INSTRUCTION7 (
        .number(Instruction[3:0]),
        .ascii(INSTRUCTION[7])
    );
	 
	 wire [7:0] ALUOP [3:0];
	 
	 	 translator ALUOP0 (
			.number(AluOp[3]),
			.ascii(ALUOP[0])
	);
	
	 translator ALUOP1 (
			.number(AluOp[2]),
			.ascii(ALUOP[1])
	);
	
	translator ALUOP2 (
			.number(AluOp[1]),
			.ascii(ALUOP[2])
	);
	
	 translator ALUOP3 (
			.number(AluOp[0]),
			.ascii(ALUOP[3])
	);
	
	 wire [7:0] IMM [7:0];
	
	translator IMM0 (
        .number(imm[31:28]),
        .ascii(IMM[0])
    );

    translator IMM1 (
        .number(imm[27:24]),
        .ascii(IMM[1])
    );

    translator IMM2 (
        .number(imm[23:20]),
        .ascii(IMM[2])
    );

    translator IMM3 (
        .number(imm[19:16]),
        .ascii(IMM[3])
    );

    translator IMM4 (
        .number(imm[15:12]),
        .ascii(IMM[4])
    );

    translator IMM5 (
        .number(imm[11:8]),
        .ascii(IMM[5])
    );

    translator IMM6 (
        .number(imm[7:4]),
        .ascii(IMM[6])
    );

    translator IMM7 (
        .number(imm[3:0]),
        .ascii(IMM[7])
    );
	 
	 wire [7:0] IMMSRC [2:0];
	 
	 translator IMMSRC0 (
			.number(IMMSrc[2]),
			.ascii(IMMSRC[0])
	);
	
	 translator IMMSRC1 (
			.number(IMMSrc[1]),
			.ascii(IMMSRC[1])
	);
	
	translator IMMSRC2 (
			.number(IMMSrc[0]),
			.ascii(IMMSRC[2])
	);
	
	 wire [7:0] MUXAOUT [7:0];
	
	translator MUXAOUT0 (
        .number(MUXA_out[31:28]),
        .ascii(MUXAOUT[0])
    );

    translator MUXAOUT1 (
        .number(MUXA_out[27:24]),
        .ascii(MUXAOUT[1])
    );

    translator MUXAOUT2 (
        .number(MUXA_out[23:20]),
        .ascii(MUXAOUT[2])
    );

    translator MUXAOUT3 (
        .number(MUXA_out[19:16]),
        .ascii(MUXAOUT[3])
    );

    translator MUXAOUT4 (
        .number(MUXA_out[15:12]),
        .ascii(MUXAOUT[4])
    );

    translator MUXAOUT5 (
        .number(MUXA_out[11:8]),
        .ascii(MUXAOUT[5])
    );

    translator MUXAOUT6 (
        .number(MUXA_out[7:4]),
        .ascii(MUXAOUT[6])
    );

    translator MUXAOUT7 (
        .number(MUXA_out[3:0]),
        .ascii(MUXAOUT[7])
    );
	 
	 wire [7:0] MUXBOUT [7:0];
	 
	 translator MUXBOUT0 (
        .number(MUXB_out[31:28]),
        .ascii(MUXBOUT[0])
    );

    translator MUXBOUT1 (
        .number(MUXB_out[27:24]),
        .ascii(MUXBOUT[1])
    );

    translator MUXBOUT2 (
        .number(MUXB_out[23:20]),
        .ascii(MUXBOUT[2])
    );

    translator MUXBOUT3 (
        .number(MUXB_out[19:16]),
        .ascii(MUXBOUT[3])
    );

    translator MUXBOUT4 (
        .number(MUXB_out[15:12]),
        .ascii(MUXBOUT[4])
    );

    translator MUXBOUT5 (
        .number(MUXB_out[11:8]),
        .ascii(MUXBOUT[5])
    );

    translator MUXBOUT6 (
        .number(MUXB_out[7:4]),
        .ascii(MUXBOUT[6])
    );

    translator MUXBOUT7 (
        .number(MUXB_out[3:0]),
        .ascii(MUXBOUT[7])
    );
	 
	 wire [7:0] NEXTPC [7:0];
	 
	 translator NEXTPC0 (
        .number(next_pc[31:28]),
        .ascii(NEXTPC[0])
    );

    translator NEXTPC1 (
        .number(next_pc[27:24]),
        .ascii(NEXTPC[1])
    );

    translator NEXTPC2 (
        .number(next_pc[23:20]),
        .ascii(NEXTPC[2])
    );

    translator NEXTPC3 (
        .number(next_pc[19:16]),
        .ascii(NEXTPC[3])
    );

    translator NEXTPC4 (
        .number(next_pc[15:12]),
        .ascii(NEXTPC[4])
    );

    translator NEXTPC5 (
        .number(next_pc[11:8]),
        .ascii(NEXTPC[5])
    );

    translator NEXTPC6 (
        .number(next_pc[7:4]),
        .ascii(NEXTPC[6])
    );

    translator NEXTPC7 (
        .number(next_pc[3:0]),
        .ascii(NEXTPC[7])
    );
	
	 wire [7:0] RUDATAWRSRC [1:0];
	 
	 translator RUDATAWRSRC0 (
			.number(RUDataWrSrc[1]),
			.ascii(RUDATAWRSRC[0])
	);
	
	 translator RUDATAWRSRC1 (
			.number(RUDataWrSrc[0]),
			.ascii(RUDATAWRSRC[1])
	);
	 
    wire [7:0] DMCTRL [2:0];
	 
	 translator DMCTRL0 (
			.number(DMCtrl[2]),
			.ascii(DMCTRL[0])
	);
	
	 translator DMCTRL1 (
			.number(DMCtrl[1]),
			.ascii(DMCTRL[1])
	);
	
	translator DMCTRL2 (
			.number(DMCtrl[0]),
			.ascii(DMCTRL[2])
	);
	 
    wire [7:0] BROP [4:0];
	 
	 translator BROP0 (
			.number(BrOp[4]),
			.ascii(BROP[0])
	);
	
	 translator BROP1 (
			.number(BrOp[3]),
			.ascii(BROP[1])
	);
	
	translator BROP2 (
			.number(BrOp[2]),
			.ascii(BROP[2])
	);
	
	translator BROP3 (
			.number(BrOp[1]),
			.ascii(BROP[3])
	);
	
	translator BROP4 (
			.number(BrOp[0]),
			.ascii(BROP[4])
	);
	 
    wire	[7:0] BUOUT;
	 
	 translator BUOUT0 (
			.number(BUOut),
			.ascii(BUOUT)
	);
	 
    wire [7:0] DMWR;
	 
	 translator DMWR0 (
			.number(DMWr),
			.ascii(DMWR)
	);
	 
    wire [7:0] RUWR;
	 
	 translator RUWR0 (
			.number(RuWr),
			.ascii(RUWR)
	);
	 
    wire [7:0] ALUBSRC;
	 
	 translator ALUBSRC0 (
			.number(ALUBSrc),
			.ascii(ALUBSRC)
	);
	 
    wire [7:0] ALUASRC;
	 
	 translator ALUASRC0 (
			.number(ALUASrc),
			.ascii(ALUASRC)
	);
	
	wire [7:0] REGISTER [7:0];
	
	 translator REGISTER0 (
        .number(register_show[31:28]),
        .ascii(REGISTER[0])
    );

    translator REGISTER1 (
        .number(register_show[27:24]),
        .ascii(REGISTER[1])
    );

    translator REGISTER2 (
        .number(register_show[23:20]),
        .ascii(REGISTER[2])
    );

    translator REGISTER3 (
        .number(register_show[19:16]),
        .ascii(REGISTER[3])
    );

    translator REGISTER4 (
        .number(register_show[15:12]),
        .ascii(REGISTER[4])
    );

    translator REGISTER5 (
        .number(register_show[11:8]),
        .ascii(REGISTER[5])
    );

    translator REGISTER6 (
        .number(register_show[7:4]),
        .ascii(REGISTER[6])
    );

    translator REGISTER7 (
        .number(register_show[3:0]),
        .ascii(REGISTER[7])
    );
	 
	 wire [7:0] MEMORYB [7:0];
	 wire [7:0] MEMORYH [1:0];
	 
	 translator MEMORYB0 (
        .number(memory_show[7]),
        .ascii(MEMORYB[0])
    );

    translator MEMORYB1 (
        .number(memory_show[6]),
        .ascii(MEMORYB[1])
    );

    translator MEMORYB2 (
        .number(memory_show[5]),
        .ascii(MEMORYB[2])
    );

    translator MEMORYB3 (
        .number(memory_show[4]),
        .ascii(MEMORYB[3])
    );

    translator MEMORYB4 (
        .number(memory_show[3]),
        .ascii(MEMORYB[4])
    );

    translator MEMORYB5 (
        .number(memory_show[2]),
        .ascii(MEMORYB[5])
    );

    translator MEMORYB6 (
        .number(memory_show[1]),
        .ascii(MEMORYB[6])
    );

    translator MEMORYB7 (
        .number(memory_show[0]),
        .ascii(MEMORYB[7])
    );
	 
	 translator MEMORYH0 (
        .number(memory_show[7:4]),
        .ascii(MEMORYH[0])
    );

    translator MEMORYH1 (
        .number(memory_show[3:0]),
        .ascii(MEMORYH[1])
    );
	 
	 wire [7:0] INSTRUCTIONMEM [7:0];
	 
	 translator INSTRUCTIONMEM0 (
        .number(instructions_show[31:28]),
        .ascii(INSTRUCTIONMEM[0])
    );

    translator INSTRUCTIONMEM1 (
        .number(instructions_show[27:24]),
        .ascii(INSTRUCTIONMEM[1])
    );

    translator INSTRUCTIONMEM2 (
        .number(instructions_show[23:20]),
        .ascii(INSTRUCTIONMEM[2])
    );

    translator INSTRUCTIONMEM3 (
        .number(instructions_show[19:16]),
        .ascii(INSTRUCTIONMEM[3])
    );

    translator INSTRUCTIONMEM4 (
        .number(instructions_show[15:12]),
        .ascii(INSTRUCTIONMEM[4])
    );

    translator INSTRUCTIONMEM5 (
        .number(instructions_show[11:8]),
        .ascii(INSTRUCTIONMEM[5])
    );

    translator INSTRUCTIONMEM6 (
        .number(instructions_show[7:4]),
        .ascii(INSTRUCTIONMEM[6])
    );

    translator INSTRUCTIONMEM7 (
        .number(instructions_show[3:0]),
        .ascii(INSTRUCTIONMEM[7])
    );
	 

    //======================================================
    // VGA signal definitions
    //======================================================
    wire [10:0] x;       // Current pixel X coordinate
    wire [9:0]  y;       // Current pixel Y coordinate
    wire        videoOn; // Active video signal
    wire        vgaclk;  // VGA pixel clock

    //------------------------------------------------------
    // VGA clock generator (PLL)
    //------------------------------------------------------
    clock1280x800 vgaclock (
        .clock50(clock),  // 50 MHz reference clock
        .reset(sw0),      // System reset
        .vgaclk(vgaclk)   // Generated VGA clock (~83.5 MHz)
    );

    assign vga_clock = vgaclk;  // Output VGA clock to connector

    //------------------------------------------------------
    // VGA controller (1280x800 @ 60Hz)
    //------------------------------------------------------
    vga_controller_1280x800 ctrl (
        .clk(vgaclk),
        .reset(sw0),
        .video_on(videoOn),
        .hsync(vga_hsync),
        .vsync(vga_vsync),
        .hcount(x),
        .vcount(y)
    );

    //======================================================
    // 8x16 Font Renderer
    //======================================================
    reg  [7:0] ascii_code;     // ASCII character currently being drawn
    wire [3:0] row_in_char;    // Pixel row inside character (0–15)
    wire [2:0] col_in_char;    // Pixel column inside character (0–7)
    wire       pixel_on;       // Indicates if pixel is active for this character

    font_renderer font_inst (
        .clk(vgaclk),
        .ascii_code(ascii_code),
        .row_in_char(row_in_char),
        .col_in_char(col_in_char),
        .pixel_on(pixel_on)
    );
			reg [7:0] mensaje1 [0:87];
		  
		   reg [7:0] mensaje2 [0:87];
		  
		   reg [7:0] mensaje3 [0:87];
		  
			reg [7:0] mensaje4 [0:87];
		  
			reg [7:0] mensaje5 [0:87];
		  
		   reg [7:0] mensaje6 [0:87];
		  
		   reg [7:0] mensaje7 [0:87];
		  
		   reg [7:0] mensaje8 [0:87];
		  
			reg [7:0] mensaje9 [0:87];
		  
			reg [7:0] mensaje10 [0:87];
		  
			reg [7:0] mensaje11 [0:87];
		  
			reg [7:0] mensaje12 [0:87];
		  
			reg [7:0] mensaje13 [0:87];
		  
			reg [7:0] mensaje14 [0:87];
		  
			reg [7:0] mensaje15 [0:87];
		  
			reg [7:0] mensaje16 [0:87];
		  
		   reg [7:0] mensaje17 [0:87];
		  
		   reg [7:0] mensaje18 [0:87];
		  
			reg [7:0] mensaje19 [0:87];
		  
			reg [7:0] mensaje20 [0:87];
		  
			reg [7:0] mensaje21 [0:87];
		  
			reg [7:0] mensaje22 [0:87];
		  
			reg [7:0] mensaje23 [0:87];
		  
		   reg [7:0] mensaje24 [0:87];
		  
		   reg [7:0] mensaje25 [0:87];
		  
		   reg [7:0] mensaje26 [0:87];
		  
		   reg [7:0] mensaje27 [0:87];
		  
		   reg [7:0] mensaje28 [0:87];
		  
		   reg [7:0] mensaje29 [0:87];
		  
		   reg [7:0] mensaje30 [0:87];
		  
		   reg [7:0] mensaje31 [0:87];
		  
		   reg [7:0] mensaje32 [0:87];
		  
		   reg [7:0] mensaje33 [0:87];
		  
		   reg [7:0] mensaje34 [0:87];
		  
		   reg [7:0] mensaje35 [0:87];
		  
		   reg [7:0] mensaje36 [0:87];
		  
			reg [7:0] mensaje37 [0:87];
		  
		   reg [7:0] mensaje38 [0:87];
		  
			reg [7:0] mensaje39 [0:87];
		  
			reg [7:0] mensaje40 [0:87];
		  
		   reg [7:0] mensaje41 [0:87];
		  
			reg [7:0] mensaje42 [0:87];
		  
			reg [7:0] mensaje43 [0:87];
		  	 
//======================================================
// TEXT RENDERING SECTION
// Description: Defines character cell geometry, 
//              text area boundaries, ASCII selection logic,
//              and VGA output color based on text rendering.
//======================================================

// ----------------------------
// Character cell dimensions
// ----------------------------
parameter CHAR_W = 8;   // Character width in pixels
parameter CHAR_H = 16;  // Character height in pixels

// ----------------------------
// Text position and coordinates
// ----------------------------
wire [5:0] ROW = y / CHAR_H;       // Determine which text row we are on
parameter TEXT_X = 288;            // Starting X coordinate of the text area
wire [9:0] TEXT_Y = ROW * CHAR_H;  // Y coordinate aligned to the current row

// ----------------------------
// Determine character column and text area boundaries
// ----------------------------
wire [7:0] char_col = (x - TEXT_X) / CHAR_W; // Which column in the row
wire inside_text = (x >= TEXT_X && x < TEXT_X + CHAR_W * 88 &&
                    y >= TEXT_Y && y < TEXT_Y + CHAR_H); // Check if pixel is inside text zone

// ----------------------------
// Character-relative pixel position
// ----------------------------
assign row_in_char = (y - TEXT_Y) % CHAR_H; // Row inside the current character (0–15)
assign col_in_char = (x - TEXT_X) % CHAR_W; // Column inside the current character (0–7)

integer i;

always @(*) begin
    if (Break) begin
        // Si hay reset, llenamos todo con ceros
        for (i = 0; i < 88; i = i + 1) begin
            mensaje1[i] <= 8'd32; 
				mensaje2[i] <= 8'd32;
				mensaje3[i] <= 8'd32;
				mensaje4[i] <= 8'd32;
				mensaje5[i] <= 8'd32;
				mensaje6[i] <= 8'd32;
				mensaje7[i] <= 8'd32;
				mensaje8[i] <= 8'd32;
				mensaje9[i] <= 8'd32;
				mensaje10[i] <= 8'd32;
				mensaje11[i] <= 8'd32;
				mensaje12[i] <= 8'd32;
				mensaje13[i] <= 8'd32;
				mensaje14[i] <= 8'd32;
				mensaje15[i] <= 8'd32;
				mensaje16[i] <= 8'd32;
				mensaje17[i] <= 8'd32;
				mensaje18[i] <= 8'd32;
				mensaje19[i] <= 8'd32;
				mensaje20[i] <= 8'd32;
				mensaje21[i] <= 8'd32;
				mensaje23[i] <= 8'd32;
				mensaje24[i] <= 8'd32;
				mensaje25[i] <= 8'd32;
				mensaje26[i] <= 8'd32;
				mensaje27[i] <= 8'd32;
				mensaje28[i] <= 8'd32;
				mensaje29[i] <= 8'd32;
				mensaje30[i] <= 8'd32;
				mensaje31[i] <= 8'd32;
				mensaje32[i] <= 8'd32;
				mensaje33[i] <= 8'd32;
				mensaje34[i] <= 8'd32;
				mensaje35[i] <= 8'd32;
				mensaje36[i] <= 8'd32;
				mensaje37[i] <= 8'd32;
				mensaje38[i] <= 8'd32;
				mensaje39[i] <= 8'd32;
				mensaje40[i] <= 8'd32;
				mensaje41[i] <= 8'd32;
				mensaje42[i] <= 8'd32;
				mensaje43[i] <= 8'd32;
        end
		  
		  for (i = 0; i < 36 || (i > 49 && i < 88); i = i + 1) begin
            mensaje22[i] <= 8'd32;
        end
		  mensaje22[36] = 8'd69; //E
		  mensaje22[37] = 8'd78; //N
		  mensaje22[38] = 8'd68; //D
		  mensaje22[39] = 8'd32; //SPACE
		  mensaje22[40] = 8'd79; //O
		  mensaje22[41] = 8'd70; //F
		  mensaje22[42] = 8'd32; //SPACE
		  mensaje22[43] = 8'd80; //P
		  mensaje22[44] = 8'd82; //R
		  mensaje22[45] = 8'd79; //O
		  mensaje22[46] = 8'd71; //G
		  mensaje22[47] = 8'd82; //R
		  mensaje22[48] = 8'd65; //A
		  mensaje22[49] = 8'd77; //M
		  
    end 
    else begin
	 
			 mensaje1[0]   = 8'd32;  // SPACE
			 mensaje1[1]   = 8'd124; // |
			 mensaje1[2]   = 8'd82;  // R
			 mensaje1[3]   = 8'd69;  // E
			 mensaje1[4]   = 8'd71;  // G
			 mensaje1[5]   = 8'd73;  // I
			 mensaje1[6]   = 8'd83;  // S
			 mensaje1[7]   = 8'd84;  // T
			 mensaje1[8]   = 8'd69;  // E
			 mensaje1[9]   = 8'd82;  // R
			 mensaje1[10]  = 8'd32;  // SPACE
			 mensaje1[11]  = 8'd85;  // U
			 mensaje1[12]  = 8'd78;  // N
			 mensaje1[13]  = 8'd73;  // I
			 mensaje1[14]  = 8'd84;  // T
			 mensaje1[15]  = 8'd124; // |
			 mensaje1[16]  = 8'd32;  // SPACE
			 mensaje1[17]  = 8'd32;  // SPACE
			 mensaje1[18]  = 8'd32;  // SPACE
			 mensaje1[19]  = 8'd73;  // I
			 mensaje1[20]  = 8'd78;  // N
			 mensaje1[21]  = 8'd83;  // S
			 mensaje1[22]  = 8'd84;  // T
			 mensaje1[23]  = 8'd82;  // R
			 mensaje1[24]  = 8'd85;  // U
			 mensaje1[25]  = 8'd67;  // C
			 mensaje1[26]  = 8'd84;  // T
			 mensaje1[27]  = 8'd73;  // I
			 mensaje1[28]  = 8'd79;  // O
			 mensaje1[29]  = 8'd78;  // N
			 mensaje1[30]  = 8'd61;  // =
			 mensaje1[31]  = INSTRUCTION[0];
			 mensaje1[32]  = INSTRUCTION[1];
			 mensaje1[33]  = INSTRUCTION[2];
			 mensaje1[34]  = INSTRUCTION[3];
			 mensaje1[35]  = INSTRUCTION[4];
			 mensaje1[36]  = INSTRUCTION[5];
			 mensaje1[37]  = INSTRUCTION[6];
			 mensaje1[38]  = INSTRUCTION[7];
			 mensaje1[39]  = 8'd32;  // SPACE 
			 mensaje1[40]  = 8'd32;  // SPACE 
			 mensaje1[41]  = 8'd32;  // SPACE 
			 mensaje1[42]  = 8'd32;  // SPACE
			 mensaje1[43]  = 8'd32;  // SPACE
			 mensaje1[44]  = 8'd32;  // SPACE
			 mensaje1[45]  = 8'd32;  // SPACE
			 mensaje1[46]  = 8'd32;  // SPACE
			 mensaje1[47]  = 8'd32;  // SPACE
			 mensaje1[48]  = 8'd32;  // SPACE
			 mensaje1[49]  = 8'd32;  // SPACE
			 mensaje1[50]  = 8'd32;  // SPACE
			 mensaje1[51]  = 8'd124;  // |
			 mensaje1[52]  = 8'd68;  // D
			 mensaje1[53]  = 8'd65;  // A
			 mensaje1[54]  = 8'd84;  // T
			 mensaje1[55]  = 8'd65;  // A
			 mensaje1[56]  = 8'd32;  // SPACE
			 mensaje1[57]  = 8'd77;  // M
			 mensaje1[58]  = 8'd69;  // E
			 mensaje1[59]  = 8'd77;  // M
			 mensaje1[60]  = 8'd79;  // O
			 mensaje1[61]  = 8'd82;  // R
			 mensaje1[62]  = 8'd89;  // Y
			 mensaje1[63]  = 8'd32;  // SPACE
			 mensaje1[64]  = 8'd124; // |
			 mensaje1[65]  = 8'd32;  // SPACE
			 mensaje1[66]  = 8'd32;  // SPACE
			 mensaje1[67]  = 8'd32;  // SPACE
			 mensaje1[68]  = 8'd32;  // SPACE
			 mensaje1[69]  = 8'd32;  // SPACE
			 mensaje1[70]  = 8'd124; // |
			 mensaje1[71]  = 8'd32;  // SPACE
			 mensaje1[72]  = 8'd73;  // I
			 mensaje1[73]  = 8'd78;  // N
			 mensaje1[74]  = 8'd83;  // S
			 mensaje1[75]  = 8'd84;  // T
			 mensaje1[76]  = 8'd82;  // R
			 mensaje1[77]  = 8'd85;  // U
			 mensaje1[78]  = 8'd67;  // C
			 mensaje1[79]  = 8'd84;  // T
			 mensaje1[80]  = 8'd73;  // I
			 mensaje1[81]  = 8'd79;  // O
			 mensaje1[82]  = 8'd78;  // N
			 mensaje1[83]  = 8'd83;  // S
			 mensaje1[84]  = 8'd32;  // SPACE
			 mensaje1[85]  = 8'd32;  // SPACE
			 mensaje1[86]  = 8'd124; // |
			 mensaje1[87]  = 8'd32;  // SPACE
			 
			 mensaje2[0]  = 8'd32;  // SPACE
			 mensaje2[1]  = 8'd124; // |
			 mensaje2[2]  = 8'd32;  // SPACE
			 mensaje2[3]  = 8'd32;  // SPACE
			 mensaje2[4]  = 8'd32;  // SPACE
			 mensaje2[5]  = 8'd32;  // SPACE
			 mensaje2[6]  = 8'd32;  // SPACE
			 mensaje2[7]  = 8'd32;  // SPACE
			 mensaje2[8]  = 8'd124;  // |
			 mensaje2[9]  = 8'd32;  // SPACE
			 mensaje2[10] = 8'd32;  // SPACE
			 mensaje2[11] = 8'd32;  // SPACE
			 mensaje2[12] = 8'd32;  // SPACE
			 mensaje2[13]  = 8'd32;  // SPACE
			 mensaje2[14]  = 8'd32;  // SPACE
			 mensaje2[15]  = 8'd124; // |
			 mensaje2[16]  = 8'd32;  // SPACE
			 mensaje2[17]  = 8'd32;  // SPACE
			 mensaje2[18]  = 8'd32;  // SPACE
			 mensaje2[19]  = 8'd32;  // SPACE
			 mensaje2[20]  = 8'd32;  // SPACE
			 mensaje2[21]  = 8'd32;  // SPACE
			 mensaje2[22]  = 8'd32;  // SPACE
			 mensaje2[23] = 8'd32;  // SPACE
			 mensaje2[24] = 8'd32;  // SPACE
			 mensaje2[25] = 8'd32;  // SPACE
			 mensaje2[26]  = 8'd32;  // SPACE
			 mensaje2[27]  = 8'd32;  // SPACE
			 mensaje2[28]  = 8'd32;  // SPACE
			 mensaje2[29]  = 8'd32;  // SPACE
			 mensaje2[30]  = 8'd32;  // SPACE
			 mensaje2[31]  = 8'd32;  // SPACE
			 mensaje2[32]  = 8'd32;  // SPACE
			 mensaje2[33]  = 8'd32;  // SPACE
			 mensaje2[34]  = 8'd32;  // SPACE
			 mensaje2[35]  = 8'd32;  // SPACE
			 mensaje2[36] = 8'd32;  // SPACE
			 mensaje2[37] = 8'd32;  // SPACE
			 mensaje2[38] = 8'd32;  // SPACE
			 mensaje2[39]  = 8'd32;  // SPACE
			 mensaje2[40]  = 8'd32;  // SPACE
			 mensaje2[41]  = 8'd32;  // SPACE
			 mensaje2[42]  = 8'd32;  // SPACE
			 mensaje2[43]  = 8'd32;  // SPACE
			 mensaje2[44]  = 8'd32;  // SPACE
			 mensaje2[45]  = 8'd32;  // SPACE
			 mensaje2[46]  = 8'd32;  // SPACE
			 mensaje2[47]  = 8'd32;  // SPACE
			 mensaje2[48]  = 8'd32;  // SPACE
			 mensaje2[49] = 8'd32;  // SPACE
			 mensaje2[50] = 8'd32;  // SPACE
			 mensaje2[51] = 8'd124;  // |
			 mensaje2[52]  = 8'd32;  // SPACE
			 mensaje2[53]  = 8'd32;  // SPACE
			 mensaje2[54]  = 8'd32;  // SPACE
			 mensaje2[55]  = 8'd32;  // SPACE
			 mensaje2[56]  = 8'd32;  // SPACE
			 mensaje2[57]  = 8'd32;  // SPACE
			 mensaje2[58]  = 8'd32;  // SPACE
			 mensaje2[59]  = 8'd32;  // SPACE
			 mensaje2[60]  = 8'd32;  // SPACE
			 mensaje2[61]  = 8'd124;  // |
			 mensaje2[62] = 8'd32;  // SPACE
			 mensaje2[63] = 8'd32;  // SPACE
			 mensaje2[64] = 8'd124;  // |
			 mensaje2[65]  = 8'd32;  // SPACE
			 mensaje2[66]  = 8'd32;  // SPACE
			 mensaje2[67]  = 8'd32;  // SPACE
			 mensaje2[68]  = 8'd32;  // SPACE
			 mensaje2[69]  = 8'd32;  // SPACE
			 mensaje2[70]  = 8'd124;  // |
			 mensaje2[71]  = 8'd32;  // SPACE
			 mensaje2[72]  = 8'd32;  // SPACE
			 mensaje2[73]  = 8'd32;  // SPACE
			 mensaje2[74]  = 8'd32;  // SPACE
			 mensaje2[75] = 8'd32;  // SPACE
			 mensaje2[76] = 8'd32;  // SPACE
			 mensaje2[77] = 8'd32;  // SPACE
			 mensaje2[78]  = 8'd124;  // |
			 mensaje2[79]  = 8'd32;  // SPACE
			 mensaje2[80]  = 8'd32;  // SPACE
			 mensaje2[81]  = 8'd32;  // SPACE
			 mensaje2[82]  = 8'd32;  // SPACE
			 mensaje2[83]  = 8'd32;  // SPACE
			 mensaje2[84]  = 8'd32;  // SPACE
			 mensaje2[85]  = 8'd32;  // SPACE
			 mensaje2[86]  = 8'd124;  // |
			 mensaje2[87]  = 8'd32;  // SPACE
			 
			 mensaje3[0]  = 8'd32;  // SPACE
			 mensaje3[1]  = 8'd124; // |
			 mensaje3[2]  = 8'd32;  // SPACE
			 mensaje3[3] = REGISTER[0];
			 mensaje3[4] = REGISTER[1];
			 mensaje3[5] = REGISTER[2];
			 mensaje3[6] = REGISTER[3]; 
			 mensaje3[7]  = 8'd32;  // SPACE
			 mensaje3[8]  = 8'd124;  // |
			 mensaje3[9]  = 8'd32;  // SPACE
			 mensaje3[10] = REGISTER[4];
			 mensaje3[11] = REGISTER[5];
			 mensaje3[12] = REGISTER[6];
			 mensaje3[13] = REGISTER[7]; 
			 mensaje3[14]  = 8'd32;  // SPACE
			 mensaje3[15]  = 8'd124; // |
			 mensaje3[16]  = 8'd32;  // SPACE
			 mensaje3[17]  = 8'd32;  // SPACE
			 mensaje3[18]  = 8'd32;  // SPACE
			 mensaje3[19]  = 8'd80;  // P
			 mensaje3[20]  = 8'd67;  // C
			 mensaje3[21]  = 8'd32;  // SPACE
			 mensaje3[22]  = 8'd61;  // =
			 mensaje3[23] = 8'd32;  // SPACE
			 mensaje3[24] = PC[0];
			 mensaje3[25] = PC[1];
			 mensaje3[26] = PC[2];
			 mensaje3[27] = PC[3];
			 mensaje3[28] = PC[4];
			 mensaje3[29] = PC[5];
			 mensaje3[30] = PC[6];
			 mensaje3[31] = PC[7];
			 mensaje3[32]  = 8'd32;  // SPACE
			 mensaje3[33]  = 8'd32;  // SPACE
			 mensaje3[34]  = 8'd32;  // SPACE
			 mensaje3[35]  = 8'd78;  // N
			 mensaje3[36] = 8'd69;  // E
			 mensaje3[37] = 8'd88;  // X
			 mensaje3[38] = 8'd84;  // T
			 mensaje3[39]  = 8'd80;  // P 
			 mensaje3[40]  = 8'd67;  // C 
			 mensaje3[41]  = 8'd61;  // =
			 mensaje3[42] = NEXTPC[0];
			 mensaje3[43] = NEXTPC[1];
			 mensaje3[44] = NEXTPC[2];
			 mensaje3[45] = NEXTPC[3];
			 mensaje3[46] = NEXTPC[4];
			 mensaje3[47] = NEXTPC[5];
			 mensaje3[48] = NEXTPC[6];
			 mensaje3[49] = NEXTPC[7]; 
			 mensaje3[50] = 8'd32;  // SPACE
			 mensaje3[51] = 8'd124;  // |
			 mensaje3[52] = MEMORYB[0];
			 mensaje3[53] = MEMORYB[1];
			 mensaje3[54] = MEMORYB[2];
			 mensaje3[55] = MEMORYB[3];
			 mensaje3[56] = MEMORYB[4];
			 mensaje3[57] = MEMORYB[5];
			 mensaje3[58] = MEMORYB[6];
			 mensaje3[59] = MEMORYB[7];
			 mensaje3[60]  = 8'd32;  // SPACE
			 mensaje3[61]  = 8'd124;  // |
			 mensaje3[62] = MEMORYH[0];
			 mensaje3[63] = MEMORYH[1];  
			 mensaje3[64] = 8'd124;  // |
			 mensaje3[65]  = 8'd32;  // SPACE
			 mensaje3[66]  = 8'd32;  // SPACE
			 mensaje3[67]  = 8'd32;  // SPACE
			 mensaje3[68]  = 8'd32;  // SPACE
			 mensaje3[69]  = 8'd32;  // SPACE
			 mensaje3[70]  = 8'd124;  // |
			 mensaje3[71]  = 8'd32;  // SPACE
			 mensaje3[72]  = 8'd32;  // SPACE
			 mensaje3[73] = INSTRUCTIONMEM[0];
			 mensaje3[74] = INSTRUCTIONMEM[1];
			 mensaje3[75] = INSTRUCTIONMEM[2];
			 mensaje3[76] = INSTRUCTIONMEM[3]; 
			 mensaje3[77] = 8'd32;  // SPACE
			 mensaje3[78]  = 8'd124;  // |
			 mensaje3[79]  = 8'd32;  // SPACE
			 mensaje3[80] = INSTRUCTIONMEM[4];
			 mensaje3[81] = INSTRUCTIONMEM[5];
			 mensaje3[82] = INSTRUCTIONMEM[6];
			 mensaje3[83] = INSTRUCTIONMEM[7]; 
			 mensaje3[84]  = 8'd32;  // SPACE
			 mensaje3[85]  = 8'd32;  // SPACE
			 mensaje3[86]  = 8'd124;  // |
			 mensaje3[87]  = 8'd32;  // SPACE
			 
			 mensaje4[0]  = 8'd32;  // SPACE
			 mensaje4[1]  = 8'd124; // |
			 mensaje4[2]  = 8'd32;  // SPACE 
			 mensaje4[3] = REGISTER[0];
			 mensaje4[4] = REGISTER[1];
			 mensaje4[5] = REGISTER[2];
			 mensaje4[6] = REGISTER[3]; 
			 mensaje4[7]  = 8'd32;  // SPACE 
			 mensaje4[8]  = 8'd124;  // |
			 mensaje4[9]  = 8'd32;  // SPACE 
			 mensaje4[10] = REGISTER[4];
			 mensaje4[11] = REGISTER[5];
			 mensaje4[12] = REGISTER[6];
			 mensaje4[13] = REGISTER[7]; 
			 mensaje4[14]  = 8'd32;  // SPACE 
			 mensaje4[15]  = 8'd124; // |
			 mensaje4[16]  = 8'd32;  // SPACE
			 mensaje4[17]  = 8'd32;  // SPACE
			 mensaje4[18]  = 8'd32;  // SPACE
			 mensaje4[19]  = 8'd32;  // SPACE
			 mensaje4[20]  = 8'd32;  // SPACE
			 mensaje4[21]  = 8'd32;  // SPACE
			 mensaje4[22]  = 8'd32;  // SPACE
			 mensaje4[23] = 8'd32;  // SPACE
			 mensaje4[24] = 8'd32;  //	SPACE
			 mensaje4[25] = 8'd32;  // SPACE
			 mensaje4[26]  = 8'd32;  // SPACE
			 mensaje4[27]  = 8'd32;  // SPACE
			 mensaje4[28]  = 8'd32;  // SPACE
			 mensaje4[29]  = 8'd32;  // SPACE
			 mensaje4[30]  = 8'd32;  // SPACE
			 mensaje4[31]  = 8'd32;  // SPACE
			 mensaje4[32]  = 8'd32;  // SPACE
			 mensaje4[33]  = 8'd32;  // SPACE
			 mensaje4[34]  = 8'd32;  // SPACE
			 mensaje4[35]  = 8'd32;  // SPACE
			 mensaje4[36] = 8'd32;  // SPACE
			 mensaje4[37] = 8'd32;  // SPACE
			 mensaje4[38] = 8'd32;  // SPACE
			 mensaje4[39]  = 8'd32;  // SPACE
			 mensaje4[40]  = 8'd32;  // SPACE
			 mensaje4[41]  = 8'd32;  // SPACE
			 mensaje4[42]  = 8'd32;  // SPACE
			 mensaje4[43]  = 8'd32;  // SPACE
			 mensaje4[44]  = 8'd32;  // SPACE
			 mensaje4[45]  = 8'd32;  // SPACE
			 mensaje4[46]  = 8'd32;  // SPACE
			 mensaje4[47]  = 8'd32;  // SPACE
			 mensaje4[48]  = 8'd32;  // SPACE
			 mensaje4[49] = 8'd32;  // SPACE
			 mensaje4[50] = 8'd32;  // SPACE
			 mensaje4[51] = 8'd124;  // |
			 mensaje4[52] = MEMORYB[0];
			 mensaje4[53] = MEMORYB[1];
			 mensaje4[54] = MEMORYB[2];
			 mensaje4[55] = MEMORYB[3];
			 mensaje4[56] = MEMORYB[4];
			 mensaje4[57] = MEMORYB[5];
			 mensaje4[58] = MEMORYB[6];
			 mensaje4[59] = MEMORYB[7]; 
			 mensaje4[60]  = 8'd32;  // SPACE
			 mensaje4[61]  = 8'd124;  // |
			 mensaje4[62] = MEMORYH[0];
			 mensaje4[63] = MEMORYH[1];
			 mensaje4[64] = 8'd124;  // |
			 mensaje4[65]  = 8'd32;  // SPACE
			 mensaje4[66]  = 8'd32;  // SPACE
			 mensaje4[67]  = 8'd32;  // SPACE
			 mensaje4[68]  = 8'd32;  // SPACE
			 mensaje4[69]  = 8'd32;  // SPACE
			 mensaje4[70]  = 8'd124;  // |
			 mensaje4[71]  = 8'd32;  // SPACE
			 mensaje4[72]  = 8'd32;  // SPACE
			 mensaje4[73] = INSTRUCTIONMEM[0];
			 mensaje4[74] = INSTRUCTIONMEM[1];
			 mensaje4[75] = INSTRUCTIONMEM[2];
			 mensaje4[76] = INSTRUCTIONMEM[3]; 
			 mensaje4[77] = 8'd32;  // SPACE
			 mensaje4[78]  = 8'd124;  // |
			 mensaje4[79]  = 8'd32;  // SPACE
			 mensaje4[80] = INSTRUCTIONMEM[4];
			 mensaje4[81] = INSTRUCTIONMEM[5];
			 mensaje4[82] = INSTRUCTIONMEM[6];
			 mensaje4[83] = INSTRUCTIONMEM[7];
			 mensaje4[84]  = 8'd32;  // SPACE
			 mensaje4[85]  = 8'd32;  // SPACE
			 mensaje4[86]  = 8'd124;  // |
			 mensaje4[87]  = 8'd32;  // SPACE
			 
			 mensaje5[0]  = 8'd32;  // SPACE
			 mensaje5[1]  = 8'd124; // |
			 mensaje5[2]  = 8'd32;  // SPACE 
			 mensaje5[3] = REGISTER[0];
			 mensaje5[4] = REGISTER[1];
			 mensaje5[5] = REGISTER[2];
			 mensaje5[6] = REGISTER[3];
			 mensaje5[7]  = 8'd32;  // SPACE 
			 mensaje5[8]  = 8'd124;  // |
			 mensaje5[9]  = 8'd32;  // SPACE 
			 mensaje5[10] = REGISTER[4];
			 mensaje5[11] = REGISTER[5];
			 mensaje5[12] = REGISTER[6];
			 mensaje5[13] = REGISTER[7];  
			 mensaje5[14]  = 8'd32;  // SPACE 
			 mensaje5[15]  = 8'd124; // |
			 mensaje5[16]  = 8'd32;  // SPACE
			 mensaje5[17]  = 8'd32;  // SPACE
			 mensaje5[18]  = 8'd32;  // SPACE
			 mensaje5[19]  = 8'd68;  // D
			 mensaje5[20]  = 8'd77;  // M
			 mensaje5[21]  = 8'd68;  // D
			 mensaje5[22]  = 8'd65;  // A
			 mensaje5[23] = 8'd84;  // T
			 mensaje5[24] = 8'd65;  // A
			 mensaje5[25] = 8'd79;  // O
			 mensaje5[26]  = 8'd85;  // U
			 mensaje5[27]  = 8'd84;  // T
			 mensaje5[28]  = 8'd61;  // =
			 mensaje5[29] = DMDATAOUT[0];
			 mensaje5[30] = DMDATAOUT[1];
			 mensaje5[31] = DMDATAOUT[2];
			 mensaje5[32] = DMDATAOUT[3];
			 mensaje5[33] = DMDATAOUT[4];
			 mensaje5[34] = DMDATAOUT[5];
			 mensaje5[35] = DMDATAOUT[6];
			 mensaje5[36] = DMDATAOUT[7]; 
			 mensaje5[37] = 8'd32;  // SPACE
			 mensaje5[38] = 8'd68;  // D
			 mensaje5[39]  = 8'd77;  // M 
			 mensaje5[40]  = 8'd67;  // C 
			 mensaje5[41]  = 8'd84;  // T
			 mensaje5[42]  = 8'd82;  // R
			 mensaje5[43]  = 8'd76;  // L
			 mensaje5[44]  = 8'd61;  // =
			 mensaje5[45] = DMCTRL[0];
			 mensaje5[46] = DMCTRL[1];
			 mensaje5[47] = DMCTRL[2]; 
			 mensaje5[48]  = 8'd32;  // SPACE
			 mensaje5[49] = 8'd32;  // SPACE
			 mensaje5[50] = 8'd32;  // SPACE
			 mensaje5[51] = 8'd124;  // |
			 mensaje5[52] = MEMORYB[0];
			 mensaje5[53] = MEMORYB[1];
			 mensaje5[54] = MEMORYB[2];
			 mensaje5[55] = MEMORYB[3];
			 mensaje5[56] = MEMORYB[4];
			 mensaje5[57] = MEMORYB[5];
			 mensaje5[58] = MEMORYB[6];
			 mensaje5[59] = MEMORYB[7]; 
			 mensaje5[60]  = 8'd32;  // SPACE
			 mensaje5[61]  = 8'd124;  // |
			 mensaje5[62] = MEMORYH[0];
			 mensaje5[63] = MEMORYH[1]; 
			 mensaje5[64] = 8'd124;  // |
			 mensaje5[65]  = 8'd32;  // SPACE
			 mensaje5[66]  = 8'd32;  // SPACE
			 mensaje5[67]  = 8'd32;  // SPACE
			 mensaje5[68]  = 8'd32;  // SPACE
			 mensaje5[69]  = 8'd32;  // SPACE
			 mensaje5[70]  = 8'd124;  // |
			 mensaje5[71]  = 8'd32;  // SPACE
			 mensaje5[72]  = 8'd32;  // SPACE
			 mensaje5[73] = INSTRUCTIONMEM[0];
			 mensaje5[74] = INSTRUCTIONMEM[1];
			 mensaje5[75] = INSTRUCTIONMEM[2];
			 mensaje5[76] = INSTRUCTIONMEM[3]; 
			 mensaje5[77] = 8'd32;  // SPACE
			 mensaje5[78]  = 8'd124;  // |
			 mensaje5[79]  = 8'd32;  // SPACE
			 mensaje5[80] = INSTRUCTIONMEM[4];
			 mensaje5[81] = INSTRUCTIONMEM[5];
			 mensaje5[82] = INSTRUCTIONMEM[6];
			 mensaje5[83] = INSTRUCTIONMEM[7];
			 mensaje5[84]  = 8'd32;  // SPACE
			 mensaje5[85]  = 8'd32;  // SPACE
			 mensaje5[86]  = 8'd124;  // |
			 mensaje5[87]  = 8'd32;  // SPACE
			 
			 mensaje6[0]  = 8'd32;  // SPACE
			 mensaje6[1]  = 8'd124; // |
			 mensaje6[2]  = 8'd32;  // SPACE 
			 mensaje6[3] = REGISTER[0];
			 mensaje6[4] = REGISTER[1];
			 mensaje6[5] = REGISTER[2];
			 mensaje6[6] = REGISTER[3]; 
			 mensaje6[7]  = 8'd32;  // SPACE 
			 mensaje6[8]  = 8'd124;  // |
			 mensaje6[9]  = 8'd32;  // SPACE 
			 mensaje6[10] = REGISTER[4];
			 mensaje6[11] = REGISTER[5];
			 mensaje6[12] = REGISTER[6];
			 mensaje6[13] = REGISTER[7]; 
			 mensaje6[14]  = 8'd32;  // SPACE 
			 mensaje6[15]  = 8'd124; // |
			 mensaje6[16]  = 8'd32;  // SPACE
			 mensaje6[17]  = 8'd32;  // SPACE
			 mensaje6[18]  = 8'd32;  // SPACE
			 mensaje6[19]  = 8'd32;  // SPACE
			 mensaje6[20]  = 8'd32;  // SPACE
			 mensaje6[21]  = 8'd32;  // SPACE
			 mensaje6[22]  = 8'd32;  // SPACE
			 mensaje6[23] = 8'd32;  // SPACE
			 mensaje6[24] = 8'd32;  //	SPACE
			 mensaje6[25] = 8'd32;  // SPACE
			 mensaje6[26]  = 8'd32;  // SPACE
			 mensaje6[27]  = 8'd32;  // SPACE
			 mensaje6[28]  = 8'd32;  // SPACE
			 mensaje6[29]  = 8'd32;  // SPACE
			 mensaje6[30]  = 8'd32;  // SPACE
			 mensaje6[31]  = 8'd32;  // SPACE
			 mensaje6[32]  = 8'd32;  // SPACE
			 mensaje6[33]  = 8'd32;  // SPACE
			 mensaje6[34]  = 8'd32;  // SPACE
			 mensaje6[35]  = 8'd32;  // SPACE
			 mensaje6[36] = 8'd32;  // SPACE
			 mensaje6[37] = 8'd32;  // SPACE
			 mensaje6[38] = 8'd32;  // SPACE
			 mensaje6[39]  = 8'd32;  // SPACE
			 mensaje6[40]  = 8'd32;  // SPACE
			 mensaje6[41]  = 8'd32;  // SPACE
			 mensaje6[42]  = 8'd32;  // SPACE
			 mensaje6[43]  = 8'd32;  // SPACE
			 mensaje6[44]  = 8'd32;  // SPACE
			 mensaje6[45]  = 8'd32;  // SPACE
			 mensaje6[46]  = 8'd32;  // SPACE
			 mensaje6[47]  = 8'd32;  // SPACE
			 mensaje6[48]  = 8'd32;  // SPACE
			 mensaje6[49] = 8'd32;  // SPACE
			 mensaje6[50] = 8'd32;  // SPACE
			 mensaje6[51] = 8'd124;  // |
			 mensaje6[52] = MEMORYB[0];
			 mensaje6[53] = MEMORYB[1];
			 mensaje6[54] = MEMORYB[2];
			 mensaje6[55] = MEMORYB[3];
			 mensaje6[56] = MEMORYB[4];
			 mensaje6[57] = MEMORYB[5];
			 mensaje6[58] = MEMORYB[6];
			 mensaje6[59] = MEMORYB[7]; 
			 mensaje6[60]  = 8'd32;  // SPACE
			 mensaje6[61]  = 8'd124;  // |
			 mensaje6[62] = MEMORYH[0];
			 mensaje6[63] = MEMORYH[1]; 
			 mensaje6[64] = 8'd124;  // |
			 mensaje6[65]  = 8'd32;  // SPACE
			 mensaje6[66]  = 8'd32;  // SPACE
			 mensaje6[67]  = 8'd32;  // SPACE
			 mensaje6[68]  = 8'd32;  // SPACE
			 mensaje6[69]  = 8'd32;  // SPACE
			 mensaje6[70]  = 8'd124;  // |
			 mensaje6[71]  = 8'd32;  // SPACE
			 mensaje6[72]  = 8'd32;  // SPACE
			 mensaje6[73] = INSTRUCTIONMEM[0];
			 mensaje6[74] = INSTRUCTIONMEM[1];
			 mensaje6[75] = INSTRUCTIONMEM[2];
			 mensaje6[76] = INSTRUCTIONMEM[3]; 
			 mensaje6[77] = 8'd32;  // SPACE
			 mensaje6[78]  = 8'd124;  // |
			 mensaje6[79]  = 8'd32;  // SPACE
			 mensaje6[80] = INSTRUCTIONMEM[4];
			 mensaje6[81] = INSTRUCTIONMEM[5];
			 mensaje6[82] = INSTRUCTIONMEM[6];
			 mensaje6[83] = INSTRUCTIONMEM[7]; 
			 mensaje6[84]  = 8'd32;  // SPACE
			 mensaje6[85]  = 8'd32;  // SPACE
			 mensaje6[86]  = 8'd124;  // |
			 mensaje6[87]  = 8'd32;  // SPACE
			 
			 mensaje7[0]  = 8'd32;  // SPACE
			 mensaje7[1]  = 8'd124; // |
			 mensaje7[2]  = 8'd32;  // SPACE 
			 mensaje7[3] = REGISTER[0];
			 mensaje7[4] = REGISTER[1];
			 mensaje7[5] = REGISTER[2];
			 mensaje7[6] = REGISTER[3]; 
			 mensaje7[7]  = 8'd32;  // SPACE 
			 mensaje7[8]  = 8'd124;  // |
			 mensaje7[9]  = 8'd32;  // SPACE 
			 mensaje7[10] = REGISTER[4];
			 mensaje7[11] = REGISTER[5];
			 mensaje7[12] = REGISTER[6];
			 mensaje7[13] = REGISTER[7]; 
			 mensaje7[14]  = 8'd32;  // SPACE 
			 mensaje7[15]  = 8'd124; // |
			 mensaje7[16]  = 8'd32;  // SPACE
			 mensaje7[17]  = 8'd32;  // SPACE
			 mensaje7[18]  = 8'd32;  // SPACE
			 mensaje7[19]  = 8'd73;  // I
			 mensaje7[20]  = 8'd77;  // M
			 mensaje7[21]  = 8'd77;  // M
			 mensaje7[22]  = 8'd32;  // SPACE
			 mensaje7[23] = 8'd61;  // =
			 mensaje7[24] = 8'd32;  // SPACE
			 mensaje7[25] = IMM[0];
			 mensaje7[26] = IMM[1];
			 mensaje7[27] = IMM[2];
			 mensaje7[28] = IMM[3];
			 mensaje7[29] = IMM[4];
			 mensaje7[30] = IMM[5];
			 mensaje7[31] = IMM[6];
			 mensaje7[32] = IMM[7]; 
			 mensaje7[33]  = 8'd32;  // SPACE
			 mensaje7[34]  = 8'd32;  // SPACE
			 mensaje7[35]  = 8'd32;  // SPACE
			 mensaje7[36] = 8'd32;  // SPACE
			 mensaje7[37] = 8'd32;  // SPACE
			 mensaje7[38] = 8'd68;  // D
			 mensaje7[39]  = 8'd77;  // M
			 mensaje7[40]  = 8'd87;  // W
			 mensaje7[41]  = 8'd83;  // R
			 mensaje7[42]  = 8'd61;  // =
			 mensaje7[43] = DMWR; 
			 mensaje7[44]  = 8'd32;  // SPACE
			 mensaje7[45]  = 8'd32;  // SPACE
			 mensaje7[46]  = 8'd32;  // SPACE
			 mensaje7[47]  = 8'd32;  // SPACE
			 mensaje7[48]  = 8'd32;  // SPACE
			 mensaje7[49] = 8'd32;  // SPACE
			 mensaje7[50] = 8'd32;  // SPACE
			 mensaje7[51] = 8'd124;  // |
			 mensaje7[52] = MEMORYB[0];
			 mensaje7[53] = MEMORYB[1];
			 mensaje7[54] = MEMORYB[2];
			 mensaje7[55] = MEMORYB[3];
			 mensaje7[56] = MEMORYB[4];
			 mensaje7[57] = MEMORYB[5];
			 mensaje7[58] = MEMORYB[6];
			 mensaje7[59] = MEMORYB[7]; 
			 mensaje7[60]  = 8'd32;  // SPACE
			 mensaje7[61]  = 8'd124;  // |
			 mensaje7[62] = MEMORYH[0];
			 mensaje7[63] = MEMORYH[1]; 
			 mensaje7[64] = 8'd124;  // |
			 mensaje7[65]  = 8'd32;  // SPACE
			 mensaje7[66]  = 8'd32;  // SPACE
			 mensaje7[67]  = 8'd32;  // SPACE
			 mensaje7[68]  = 8'd32;  // SPACE
			 mensaje7[69]  = 8'd32;  // SPACE
			 mensaje7[70]  = 8'd124;  // |
			 mensaje7[71]  = 8'd32;  // SPACE
			 mensaje7[72]  = 8'd32;  // SPACE
			 mensaje7[73] = INSTRUCTIONMEM[0];
			 mensaje7[74] = INSTRUCTIONMEM[1];
			 mensaje7[75] = INSTRUCTIONMEM[2];
			 mensaje7[76] = INSTRUCTIONMEM[3]; 
			 mensaje7[77] = 8'd32;  // SPACE
			 mensaje7[78]  = 8'd124;  // |
			 mensaje7[79]  = 8'd32;  // SPACE
			 mensaje7[80] = INSTRUCTIONMEM[4];
			 mensaje7[81] = INSTRUCTIONMEM[5];
			 mensaje7[82] = INSTRUCTIONMEM[6];
			 mensaje7[83] = INSTRUCTIONMEM[7]; 
			 mensaje7[84]  = 8'd32;  // SPACE
			 mensaje7[85]  = 8'd32;  // SPACE
			 mensaje7[86]  = 8'd124;  // |
			 mensaje7[87]  = 8'd32;  // SPACE
			 
			 mensaje8[0]  = 8'd32;  // SPACE
			 mensaje8[1]  = 8'd124; // |
			 mensaje8[2]  = 8'd32;  // SPACE 
			 mensaje8[3] = REGISTER[0];
			 mensaje8[4] = REGISTER[1];
			 mensaje8[5] = REGISTER[2];
			 mensaje8[6] = REGISTER[3]; 
			 mensaje8[7]  = 8'd32;  // SPACE 
			 mensaje8[8]  = 8'd124;  // |
			 mensaje8[9]  = 8'd32;  // SPACE 
			 mensaje8[10] = REGISTER[4];
			 mensaje8[11] = REGISTER[5];
			 mensaje8[12] = REGISTER[6];
			 mensaje8[13] = REGISTER[7]; 
			 mensaje8[14]  = 8'd32;  // SPACE 
			 mensaje8[15]  = 8'd124; // |
			 mensaje8[16]  = 8'd32;  // SPACE
			 mensaje8[17]  = 8'd32;  // SPACE
			 mensaje8[18]  = 8'd32;  // SPACE
			 mensaje8[19]  = 8'd32;  // SPACE
			 mensaje8[20]  = 8'd32;  // SPACE
			 mensaje8[21]  = 8'd32;  // SPACE
			 mensaje8[22]  = 8'd32;  // SPACE
			 mensaje8[23]  = 8'd32;  // SPACE
			 mensaje8[24]  = 8'd32;  //	SPACE
			 mensaje8[25]  = 8'd32;  // SPACE
			 mensaje8[26]  = 8'd32;  // SPACE
			 mensaje8[27]  = 8'd32;  // SPACE
			 mensaje8[28]  = 8'd32;  // SPACE
			 mensaje8[29]  = 8'd32;  // SPACE
			 mensaje8[30]  = 8'd32;  // SPACE
			 mensaje8[31]  = 8'd32;  // SPACE
			 mensaje8[32]  = 8'd32;  // SPACE
			 mensaje8[33]  = 8'd32;  // SPACE
			 mensaje8[34]  = 8'd32;  // SPACE
			 mensaje8[35]  = 8'd32;  // SPACE
			 mensaje8[36] = 8'd32;  // SPACE
			 mensaje8[37] = 8'd32;  // SPACE
			 mensaje8[38] = 8'd32;  // SPACE
			 mensaje8[39]  = 8'd32;  // SPACE
			 mensaje8[40]  = 8'd32;  // SPACE
			 mensaje8[41]  = 8'd32;  // SPACE
			 mensaje8[42]  = 8'd32;  // SPACE
			 mensaje8[43]  = 8'd32;  // SPACE
			 mensaje8[44]  = 8'd32;  // SPACE
			 mensaje8[45]  = 8'd32;  // SPACE
			 mensaje8[46]  = 8'd32;  // SPACE
			 mensaje8[47]  = 8'd32;  // SPACE
			 mensaje8[48]  = 8'd32;  // SPACE
			 mensaje8[49] = 8'd32;  // SPACE
			 mensaje8[50] = 8'd32;  // SPACE
			 mensaje8[51] = 8'd124;  // |
			 mensaje8[52] = MEMORYB[0];
			 mensaje8[53] = MEMORYB[1];
			 mensaje8[54] = MEMORYB[2];
			 mensaje8[55] = MEMORYB[3];
			 mensaje8[56] = MEMORYB[4];
			 mensaje8[57] = MEMORYB[5];
			 mensaje8[58] = MEMORYB[6];
			 mensaje8[59] = MEMORYB[7]; 
			 mensaje8[60]  = 8'd32;  // SPACE
			 mensaje8[61]  = 8'd124;  // |
			 mensaje8[62] = MEMORYH[0];
			 mensaje8[63] = MEMORYH[1]; 
			 mensaje8[64] = 8'd124;  // |
			 mensaje8[65]  = 8'd32;  // SPACE
			 mensaje8[66]  = 8'd32;  // SPACE
			 mensaje8[67]  = 8'd32;  // SPACE
			 mensaje8[68]  = 8'd32;  // SPACE
			 mensaje8[69]  = 8'd32;  // SPACE
			 mensaje8[70]  = 8'd124;  // |
			 mensaje8[71]  = 8'd32;  // SPACE
			 mensaje8[72]  = 8'd32;  // SPACE
			 mensaje8[73] = INSTRUCTIONMEM[0];
			 mensaje8[74] = INSTRUCTIONMEM[1];
			 mensaje8[75] = INSTRUCTIONMEM[2];
			 mensaje8[76] = INSTRUCTIONMEM[3]; 
			 mensaje8[77] = 8'd32;  // SPACE
			 mensaje8[78]  = 8'd124;  // |
			 mensaje8[79]  = 8'd32;  // SPACE
			 mensaje8[80] = INSTRUCTIONMEM[4];
			 mensaje8[81] = INSTRUCTIONMEM[5];
			 mensaje8[82] = INSTRUCTIONMEM[6];
			 mensaje8[83] = INSTRUCTIONMEM[7]; 
			 mensaje8[84]  = 8'd32;  // SPACE
			 mensaje8[85]  = 8'd32;  // SPACE
			 mensaje8[86]  = 8'd124;  // |
			 mensaje8[87]  = 8'd32;  // SPACE
			 
			 mensaje9[0]  = 8'd32;  // SPACE
			 mensaje9[1]  = 8'd124; // |
			 mensaje9[2]  = 8'd32;  // SPACE 
			 mensaje9[3] = REGISTER[0];
			 mensaje9[4] = REGISTER[1];
			 mensaje9[5] = REGISTER[2];
			 mensaje9[6] = REGISTER[3]; 
			 mensaje9[7]  = 8'd32;  // SPACE 
			 mensaje9[8]  = 8'd124;  // |
			 mensaje9[9]  = 8'd32;  // SPACE 
			 mensaje9[10] = REGISTER[4];
			 mensaje9[11] = REGISTER[5];
			 mensaje9[12] = REGISTER[6];
			 mensaje9[13] = REGISTER[7]; 
			 mensaje9[14]  = 8'd32;  // SPACE 
			 mensaje9[15]  = 8'd124; // |
			 mensaje9[16]  = 8'd32;  // SPACE
			 mensaje9[17]  = 8'd32;  // SPACE
			 mensaje9[18]  = 8'd32;  // SPACE
			 mensaje9[19]  = 8'd73;  // I
			 mensaje9[20]  = 8'd77;  // M
			 mensaje9[21]  = 8'd77;  // M
			 mensaje9[22]  = 8'd83;  // S
			 mensaje9[23] = 8'd82;  // R
			 mensaje9[24] = 8'd67;  // C
			 mensaje9[25] = 8'd32;  // SPACE
			 mensaje9[26]  = 8'd61;  // =
			 mensaje9[27] = IMMSRC[0];
			 mensaje9[28] = IMMSRC[1];
			 mensaje9[29] = IMMSRC[2]; 
			 mensaje9[30]  = 8'd32;  // SPACE
			 mensaje9[31]  = 8'd32;  // SPACE
			 mensaje9[32]  = 8'd32;  // SPACE
			 mensaje9[33]  = 8'd32;  // SPACE
			 mensaje9[34]  = 8'd32;  // SPACE
			 mensaje9[35]  = 8'd32;  // SPACE
			 mensaje9[36] = 8'd32;  // SPACE
			 mensaje9[37] = 8'd32;  // SPACE
			 mensaje9[38] = 8'd32;  // SPACE
			 mensaje9[39]  = 8'd32;  // SPACE
			 mensaje9[40]  = 8'd32;  // SPACE
			 mensaje9[41]  = 8'd32;  // SPACE
			 mensaje9[42]  = 8'd32;  // SPACE
			 mensaje9[43]  = 8'd32;  // SPACE
			 mensaje9[44]  = 8'd32;  // SPACE
			 mensaje9[45]  = 8'd32;  // SPACE
			 mensaje9[46]  = 8'd32;  // SPACE
			 mensaje9[47]  = 8'd32;  // SPACE
			 mensaje9[48]  = 8'd32;  // SPACE
			 mensaje9[49] = 8'd32;  // SPACE
			 mensaje9[50] = 8'd32;  // SPACE
			 mensaje9[51] = 8'd124;  // |
			 mensaje9[52] = MEMORYB[0];
			 mensaje9[53] = MEMORYB[1];
			 mensaje9[54] = MEMORYB[2];
			 mensaje9[55] = MEMORYB[3];
			 mensaje9[56] = MEMORYB[4];
			 mensaje9[57] = MEMORYB[5];
			 mensaje9[58] = MEMORYB[6];
			 mensaje9[59] = MEMORYB[7]; 
			 mensaje9[60]  = 8'd32;  // SPACE
			 mensaje9[61]  = 8'd124;  // |
			 mensaje9[62] = MEMORYH[0];
			 mensaje9[63] = MEMORYH[1]; 
			 mensaje9[64] = 8'd124;  // |
			 mensaje9[65]  = 8'd32;  // SPACE
			 mensaje9[66]  = 8'd32;  // SPACE
			 mensaje9[67]  = 8'd32;  // SPACE
			 mensaje9[68]  = 8'd32;  // SPACE
			 mensaje9[69]  = 8'd32;  // SPACE
			 mensaje9[70]  = 8'd124;  // |
			 mensaje9[71]  = 8'd32;  // SPACE
			 mensaje9[72]  = 8'd32;  // SPACE
			 mensaje9[73] = INSTRUCTIONMEM[0];
			 mensaje9[74] = INSTRUCTIONMEM[1];
			 mensaje9[75] = INSTRUCTIONMEM[2];
			 mensaje9[76] = INSTRUCTIONMEM[3]; 
			 mensaje9[77] = 8'd32;  // SPACE
			 mensaje9[78]  = 8'd124;  // |
			 mensaje9[79]  = 8'd32;  // SPACE
			 mensaje9[80] = INSTRUCTIONMEM[4];
			 mensaje9[81] = INSTRUCTIONMEM[5];
			 mensaje9[82] = INSTRUCTIONMEM[6];
			 mensaje9[83] = INSTRUCTIONMEM[7]; 
			 mensaje9[84]  = 8'd32;  // SPACE
			 mensaje9[85]  = 8'd32;  // SPACE
			 mensaje9[86]  = 8'd124;  // |
			 mensaje9[87]  = 8'd32;  // SPACE
			 
			 mensaje10[0]  = 8'd32;  // SPACE
			 mensaje10[1]  = 8'd124; // |
			 mensaje10[2]  = 8'd32;  // SPACE 
			 mensaje10[3] = REGISTER[0];
			 mensaje10[4] = REGISTER[1];
			 mensaje10[5] = REGISTER[2];
			 mensaje10[6] = REGISTER[3]; 
			 mensaje10[7]  = 8'd32;  // SPACE 
			 mensaje10[8]  = 8'd124;  // |
			 mensaje10[9]  = 8'd32;  // SPACE 
			 mensaje10[10] = REGISTER[4];
			 mensaje10[11] = REGISTER[5];
			 mensaje10[12] = REGISTER[6];
			 mensaje10[13] = REGISTER[7]; 
			 mensaje10[14]  = 8'd32;  // SPACE 
			 mensaje10[15]  = 8'd124; // |
			 mensaje10[16]  = 8'd32;  // SPACE
			 mensaje10[17]  = 8'd32;  // SPACE
			 mensaje10[18]  = 8'd32;  // SPACE
			 mensaje10[19]  = 8'd32;  // SPACE
			 mensaje10[20]  = 8'd32;  // SPACE
			 mensaje10[21]  = 8'd32;  // SPACE
			 mensaje10[22]  = 8'd32;  // SPACE
			 mensaje10[23] = 8'd32;  // SPACE
			 mensaje10[24] = 8'd32;  //	SPACE
			 mensaje10[25] = 8'd32;  // SPACE
			 mensaje10[26]  = 8'd32;  // SPACE
			 mensaje10[27]  = 8'd32;  // SPACE
			 mensaje10[28]  = 8'd32;  // SPACE
			 mensaje10[29]  = 8'd32;  // SPACE
			 mensaje10[30]  = 8'd32;  // SPACE
			 mensaje10[31]  = 8'd32;  // SPACE
			 mensaje10[32]  = 8'd32;  // SPACE
			 mensaje10[33]  = 8'd32;  // SPACE
			 mensaje10[34]  = 8'd32;  // SPACE
			 mensaje10[35]  = 8'd32;  // SPACE
			 mensaje10[36] = 8'd32;  // SPACE
			 mensaje10[37] = 8'd32;  // SPACE
			 mensaje10[38] = 8'd32;  // SPACE
			 mensaje10[39]  = 8'd32;  // SPACE
			 mensaje10[40]  = 8'd32;  // SPACE
			 mensaje10[41]  = 8'd32;  // SPACE
			 mensaje10[42]  = 8'd32;  // SPACE
			 mensaje10[43]  = 8'd32;  // SPACE
			 mensaje10[44]  = 8'd32;  // SPACE
			 mensaje10[45]  = 8'd32;  // SPACE
			 mensaje10[46]  = 8'd32;  // SPACE
			 mensaje10[47]  = 8'd32;  // SPACE
			 mensaje10[48]  = 8'd32;  // SPACE
			 mensaje10[49] = 8'd32;  // SPACE
			 mensaje10[50] = 8'd32;  // SPACE
			 mensaje10[51] = 8'd124;  // |
			 mensaje10[52] = MEMORYB[0];
			 mensaje10[53] = MEMORYB[1];
			 mensaje10[54] = MEMORYB[2];
			 mensaje10[55] = MEMORYB[3];
			 mensaje10[56] = MEMORYB[4];
			 mensaje10[57] = MEMORYB[5];
			 mensaje10[58] = MEMORYB[6];
			 mensaje10[59] = MEMORYB[7]; 
			 mensaje10[60]  = 8'd32;  // SPACE
			 mensaje10[61]  = 8'd124;  // |
			 mensaje10[62] = MEMORYH[0];
			 mensaje10[63] = MEMORYH[1];
			 mensaje10[64] = 8'd124;  // |
			 mensaje10[65]  = 8'd32;  // SPACE
			 mensaje10[66]  = 8'd32;  // SPACE
			 mensaje10[67]  = 8'd32;  // SPACE
			 mensaje10[68]  = 8'd32;  // SPACE
			 mensaje10[69]  = 8'd32;  // SPACE
			 mensaje10[70]  = 8'd124;  // |
			 mensaje10[71]  = 8'd32;  // SPACE
			 mensaje10[72]  = 8'd32;  // SPACE
			 mensaje10[73] = INSTRUCTIONMEM[0];
			 mensaje10[74] = INSTRUCTIONMEM[1];
			 mensaje10[75] = INSTRUCTIONMEM[2];
			 mensaje10[76] = INSTRUCTIONMEM[3]; 
			 mensaje10[77] = 8'd32;  // SPACE
			 mensaje10[78]  = 8'd124;  // |
			 mensaje10[79]  = 8'd32;  // SPACE
			 mensaje10[80] = INSTRUCTIONMEM[4];
			 mensaje10[81] = INSTRUCTIONMEM[5];
			 mensaje10[82] = INSTRUCTIONMEM[6];
			 mensaje10[83] = INSTRUCTIONMEM[7]; 
			 mensaje10[84]  = 8'd32;  // SPACE
			 mensaje10[85]  = 8'd32;  // SPACE
			 mensaje10[86]  = 8'd124;  // |
			 mensaje10[87]  = 8'd32;  // SPACE
			 
			 mensaje11[0]  = 8'd32;  // SPACE
			 mensaje11[1]  = 8'd124; // |
			 mensaje11[2]  = 8'd32;  // SPACE 
			 mensaje11[3] = REGISTER[0];
			 mensaje11[4] = REGISTER[1];
			 mensaje11[5] = REGISTER[2];
			 mensaje11[6] = REGISTER[3]; 
			 mensaje11[7]  = 8'd32;  // SPACE 
			 mensaje11[8]  = 8'd124;  // |
			 mensaje11[9]  = 8'd32;  // SPACE 
			 mensaje11[10] = REGISTER[4];
			 mensaje11[11] = REGISTER[5];
			 mensaje11[12] = REGISTER[6];
			 mensaje11[13] = REGISTER[7]; 
			 mensaje11[14]  = 8'd32;  // SPACE 
			 mensaje11[15]  = 8'd124; // |
			 mensaje11[16]  = 8'd32;  // SPACE
			 mensaje11[17]  = 8'd32;  // SPACE
			 mensaje11[18]  = 8'd32;  // SPACE
			 mensaje11[19]  = 8'd32;  // SPACE
			 mensaje11[20]  = 8'd32;  // SPACE
			 mensaje11[21]  = 8'd32;  // SPACE
			 mensaje11[22]  = 8'd32;  // SPACE
			 mensaje11[23] = 8'd32;  // SPACE
			 mensaje11[24] = 8'd32;  //	SPACE
			 mensaje11[25] = 8'd32;  // SPACE
			 mensaje11[26]  = 8'd32;  // SPACE
			 mensaje11[27]  = 8'd32;  // SPACE
			 mensaje11[28]  = 8'd32;  // SPACE
			 mensaje11[29]  = 8'd32;  // SPACE
			 mensaje11[30]  = 8'd32;  // SPACE
			 mensaje11[31]  = 8'd32;  // SPACE
			 mensaje11[32]  = 8'd32;  // SPACE
			 mensaje11[33]  = 8'd32;  // SPACE
			 mensaje11[34]  = 8'd32;  // SPACE
			 mensaje11[35]  = 8'd32;  // SPACE
			 mensaje11[36] = 8'd32;  // SPACE
			 mensaje11[37] = 8'd32;  // SPACE
			 mensaje11[38] = 8'd32;  // SPACE
			 mensaje11[39]  = 8'd32;  // SPACE
			 mensaje11[40]  = 8'd32;  // SPACE
			 mensaje11[41]  = 8'd32;  // SPACE
			 mensaje11[42]  = 8'd32;  // SPACE
			 mensaje11[43]  = 8'd32;  // SPACE
			 mensaje11[44]  = 8'd32;  // SPACE
			 mensaje11[45]  = 8'd32;  // SPACE
			 mensaje11[46]  = 8'd32;  // SPACE
			 mensaje11[47]  = 8'd32;  // SPACE
			 mensaje11[48]  = 8'd32;  // SPACE
			 mensaje11[49] = 8'd32;  // SPACE
			 mensaje11[50] = 8'd32;  // SPACE
			 mensaje11[51] = 8'd124;  // |
			 mensaje11[52] = MEMORYB[0];
			 mensaje11[53] = MEMORYB[1];
			 mensaje11[54] = MEMORYB[2];
			 mensaje11[55] = MEMORYB[3];
			 mensaje11[56] = MEMORYB[4];
			 mensaje11[57] = MEMORYB[5];
			 mensaje11[58] = MEMORYB[6];
			 mensaje11[59] = MEMORYB[7]; 
			 mensaje11[60]  = 8'd32;  // SPACE
			 mensaje11[61]  = 8'd124;  // |
			 mensaje11[62] = MEMORYH[0];
			 mensaje11[63] = MEMORYH[1];
			 mensaje11[64] = 8'd124;  // |
			 mensaje11[65]  = 8'd32;  // SPACE
			 mensaje11[66]  = 8'd32;  // SPACE
			 mensaje11[67]  = 8'd32;  // SPACE
			 mensaje11[68]  = 8'd32;  // SPACE
			 mensaje11[69]  = 8'd32;  // SPACE
			 mensaje11[70]  = 8'd124;  // |
			 mensaje11[71]  = 8'd32;  // SPACE
			 mensaje11[72]  = 8'd32;  // SPACE
			 mensaje11[73] = INSTRUCTIONMEM[0];
			 mensaje11[74] = INSTRUCTIONMEM[1];
			 mensaje11[75] = INSTRUCTIONMEM[2];
			 mensaje11[76] = INSTRUCTIONMEM[3]; 
			 mensaje11[77] = 8'd32;  // SPACE
			 mensaje11[78]  = 8'd124;  // |
			 mensaje11[79]  = 8'd32;  // SPACE
			 mensaje11[80] = INSTRUCTIONMEM[4];
			 mensaje11[81] = INSTRUCTIONMEM[5];
			 mensaje11[82] = INSTRUCTIONMEM[6];
			 mensaje11[83] = INSTRUCTIONMEM[7]; 
			 mensaje11[84]  = 8'd32;  // SPACE
			 mensaje11[85]  = 8'd32;  // SPACE
			 mensaje11[86]  = 8'd124;  // |
			 mensaje11[87]  = 8'd32;  // SPACE
			 
			 mensaje12[0]  = 8'd32;  // SPACE
			 mensaje12[1]  = 8'd124; // |
			 mensaje12[2]  = 8'd32;  // SPACE 
			 mensaje12[3] = REGISTER[0];
			 mensaje12[4] = REGISTER[1];
			 mensaje12[5] = REGISTER[2];
			 mensaje12[6] = REGISTER[3]; 
			 mensaje12[7]  = 8'd32;  // SPACE 
			 mensaje12[8]  = 8'd124;  // |
			 mensaje12[9]  = 8'd32;  // SPACE 
			 mensaje12[10] = REGISTER[4];
			 mensaje12[11] = REGISTER[5];
			 mensaje12[12] = REGISTER[6];
			 mensaje12[13] = REGISTER[7]; 
			 mensaje12[14]  = 8'd32;  // SPACE 
			 mensaje12[15]  = 8'd124; // |
			 mensaje12[16]  = 8'd32;  // SPACE
			 mensaje12[17]  = 8'd32;  // SPACE
			 mensaje12[18]  = 8'd32;  // SPACE
			 mensaje12[19]  = 8'd32;  // SPACE
			 mensaje12[20]  = 8'd32;  // SPACE
			 mensaje12[21]  = 8'd32;  // SPACE
			 mensaje12[22]  = 8'd32;  // SPACE
			 mensaje12[23] = 8'd32;  // SPACE
			 mensaje12[24] = 8'd32;  //	SPACE
			 mensaje12[25] = 8'd32;  // SPACE
			 mensaje12[26]  = 8'd32;  // SPACE
			 mensaje12[27]  = 8'd32;  // SPACE
			 mensaje12[28]  = 8'd32;  // SPACE
			 mensaje12[29]  = 8'd32;  // SPACE
			 mensaje12[30]  = 8'd32;  // SPACE
			 mensaje12[31]  = 8'd32;  // SPACE
			 mensaje12[32]  = 8'd32;  // SPACE
			 mensaje12[33]  = 8'd32;  // SPACE
			 mensaje12[34]  = 8'd32;  // SPACE
			 mensaje12[35]  = 8'd32;  // SPACE
			 mensaje12[36] = 8'd32;  // SPACE
			 mensaje12[37] = 8'd32;  // SPACE
			 mensaje12[38] = 8'd32;  // SPACE
			 mensaje12[39]  = 8'd32;  // SPACE
			 mensaje12[40]  = 8'd32;  // SPACE
			 mensaje12[41]  = 8'd32;  // SPACE
			 mensaje12[42]  = 8'd32;  // SPACE
			 mensaje12[43]  = 8'd32;  // SPACE
			 mensaje12[44]  = 8'd32;  // SPACE
			 mensaje12[45]  = 8'd32;  // SPACE
			 mensaje12[46]  = 8'd32;  // SPACE
			 mensaje12[47]  = 8'd32;  // SPACE
			 mensaje12[48]  = 8'd32;  // SPACE
			 mensaje12[49] = 8'd32;  // SPACE
			 mensaje12[50] = 8'd32;  // SPACE
			 mensaje12[51] = 8'd124;  // |
			 mensaje12[52] = MEMORYB[0];
			 mensaje12[53] = MEMORYB[1];
			 mensaje12[54] = MEMORYB[2];
			 mensaje12[55] = MEMORYB[3];
			 mensaje12[56] = MEMORYB[4];
			 mensaje12[57] = MEMORYB[5];
			 mensaje12[58] = MEMORYB[6];
			 mensaje12[59] = MEMORYB[7]; 
			 mensaje12[60]  = 8'd32;  // SPACE
			 mensaje12[61]  = 8'd124;  // |
			 mensaje12[62] = MEMORYH[0];
			 mensaje12[63] = MEMORYH[1];
			 mensaje12[64] = 8'd124;  // |
			 mensaje12[65]  = 8'd32;  // SPACE
			 mensaje12[66]  = 8'd32;  // SPACE
			 mensaje12[67]  = 8'd32;  // SPACE
			 mensaje12[68]  = 8'd32;  // SPACE
			 mensaje12[69]  = 8'd32;  // SPACE
			 mensaje12[70]  = 8'd124;  // |
			 mensaje12[71]  = 8'd32;  // SPACE
			 mensaje12[72]  = 8'd32;  // SPACE
			 mensaje12[73] = INSTRUCTIONMEM[0];
			 mensaje12[74] = INSTRUCTIONMEM[1];
			 mensaje12[75] = INSTRUCTIONMEM[2];
			 mensaje12[76] = INSTRUCTIONMEM[3]; 
			 mensaje12[77] = 8'd32;  // SPACE
			 mensaje12[78]  = 8'd124;  // |
			 mensaje12[79]  = 8'd32;  // SPACE
			 mensaje12[80] = INSTRUCTIONMEM[4];
			 mensaje12[81] = INSTRUCTIONMEM[5];
			 mensaje12[82] = INSTRUCTIONMEM[6];
			 mensaje12[83] = INSTRUCTIONMEM[7]; 
			 mensaje12[84]  = 8'd32;  // SPACE
			 mensaje12[85]  = 8'd32;  // SPACE
			 mensaje12[86]  = 8'd124;  // |
			 mensaje12[87]  = 8'd32;  // SPACE
			 
			 mensaje13[0]  = 8'd32;  // SPACE
			 mensaje13[1]  = 8'd124; // |
			 mensaje13[2]  = 8'd32;  // SPACE 
			 mensaje13[3] = REGISTER[0];
			 mensaje13[4] = REGISTER[1];
			 mensaje13[5] = REGISTER[2];
			 mensaje13[6] = REGISTER[3]; 
			 mensaje13[7]  = 8'd32;  // SPACE 
			 mensaje13[8]  = 8'd124;  // |
			 mensaje13[9]  = 8'd32;  // SPACE 
			 mensaje13[10] = REGISTER[4];
			 mensaje13[11] = REGISTER[5];
			 mensaje13[12] = REGISTER[6];
			 mensaje13[13] = REGISTER[7]; 
			 mensaje13[14]  = 8'd32;  // SPACE 
			 mensaje13[15]  = 8'd124; // |
			 mensaje13[16]  = 8'd32;  // SPACE
			 mensaje13[17]  = 8'd32;  // SPACE
			 mensaje13[18]  = 8'd32;  // SPACE
			 mensaje13[19]  = 8'd32;  // SPACE
			 mensaje13[20]  = 8'd32;  // SPACE
			 mensaje13[21]  = 8'd32;  // SPACE
			 mensaje13[22]  = 8'd32;  // SPACE
			 mensaje13[23] = 8'd32;  // SPACE
			 mensaje13[24] = 8'd32;  //	SPACE
			 mensaje13[25] = 8'd32;  // SPACE
			 mensaje13[26]  = 8'd32;  // SPACE
			 mensaje13[27]  = 8'd32;  // SPACE
			 mensaje13[28]  = 8'd32;  // SPACE
			 mensaje13[29]  = 8'd32;  // SPACE
			 mensaje13[30]  = 8'd32;  // SPACE
			 mensaje13[31]  = 8'd32;  // SPACE
			 mensaje13[32]  = 8'd32;  // SPACE
			 mensaje13[33]  = 8'd32;  // SPACE
			 mensaje13[34]  = 8'd32;  // SPACE
			 mensaje13[35]  = 8'd32;  // SPACE
			 mensaje13[36] = 8'd32;  // SPACE
			 mensaje13[37] = 8'd32;  // SPACE
			 mensaje13[38] = 8'd32;  // SPACE
			 mensaje13[39]  = 8'd32;  // SPACE
			 mensaje13[40]  = 8'd32;  // SPACE
			 mensaje13[41]  = 8'd32;  // SPACE
			 mensaje13[42]  = 8'd32;  // SPACE
			 mensaje13[43]  = 8'd32;  // SPACE
			 mensaje13[44]  = 8'd32;  // SPACE
			 mensaje13[45]  = 8'd32;  // SPACE
			 mensaje13[46]  = 8'd32;  // SPACE
			 mensaje13[47]  = 8'd32;  // SPACE
			 mensaje13[48]  = 8'd32;  // SPACE
			 mensaje13[49] = 8'd32;  // SPACE
			 mensaje13[50] = 8'd32;  // SPACE
			 mensaje13[51] = 8'd124;  // |
			 mensaje13[52] = MEMORYB[0];
			 mensaje13[53] = MEMORYB[1];
			 mensaje13[54] = MEMORYB[2];
			 mensaje13[55] = MEMORYB[3];
			 mensaje13[56] = MEMORYB[4];
			 mensaje13[57] = MEMORYB[5];
			 mensaje13[58] = MEMORYB[6];
			 mensaje13[59] = MEMORYB[7]; 
			 mensaje13[60]  = 8'd32;  // SPACE
			 mensaje13[61]  = 8'd124;  // |
			 mensaje13[62] = MEMORYH[0];
			 mensaje13[63] = MEMORYH[1];
			 mensaje13[64] = 8'd124;  // |
			 mensaje13[65]  = 8'd32;  // SPACE
			 mensaje13[66]  = 8'd32;  // SPACE
			 mensaje13[67]  = 8'd32;  // SPACE
			 mensaje13[68]  = 8'd32;  // SPACE
			 mensaje13[69]  = 8'd32;  // SPACE
			 mensaje13[70]  = 8'd124;  // |
			 mensaje13[71]  = 8'd32;  // SPACE
			 mensaje13[72]  = 8'd32;  // SPACE
			 mensaje13[73] = INSTRUCTIONMEM[0];
			 mensaje13[74] = INSTRUCTIONMEM[1];
			 mensaje13[75] = INSTRUCTIONMEM[2];
			 mensaje13[76] = INSTRUCTIONMEM[3]; 
			 mensaje13[77] = 8'd32;  // SPACE
			 mensaje13[78]  = 8'd124;  // |
			 mensaje13[79]  = 8'd32;  // SPACE
			 mensaje13[80] = INSTRUCTIONMEM[4];
			 mensaje13[81] = INSTRUCTIONMEM[5];
			 mensaje13[82] = INSTRUCTIONMEM[6];
			 mensaje13[83] = INSTRUCTIONMEM[7]; 
			 mensaje13[84]  = 8'd32;  // SPACE
			 mensaje13[85]  = 8'd32;  // SPACE
			 mensaje13[86]  = 8'd124;  // |
			 mensaje13[87]  = 8'd32;  // SPACE
			 
			 mensaje14[0]  = 8'd32;  // SPACE
			 mensaje14[1]  = 8'd124; // |
			 mensaje14[2]  = 8'd32;  // SPACE 
			 mensaje14[3] = REGISTER[0];
			 mensaje14[4] = REGISTER[1];
			 mensaje14[5] = REGISTER[2];
			 mensaje14[6] = REGISTER[3]; 
			 mensaje14[7]  = 8'd32;  // SPACE 
			 mensaje14[8]  = 8'd124;  // |
			 mensaje14[9]  = 8'd32;  // SPACE 
			 mensaje14[10] = REGISTER[4];
			 mensaje14[11] = REGISTER[5];
			 mensaje14[12] = REGISTER[6];
			 mensaje14[13] = REGISTER[7]; 
			 mensaje14[14]  = 8'd32;  // SPACE 
			 mensaje14[15]  = 8'd124; // |
			 mensaje14[16]  = 8'd32;  // SPACE
			 mensaje14[17]  = 8'd32;  // SPACE
			 mensaje14[18]  = 8'd32;  // SPACE
			 mensaje14[19]  = 8'd32;  // SPACE
			 mensaje14[20]  = 8'd32;  // SPACE
			 mensaje14[21]  = 8'd32;  // SPACE
			 mensaje14[22]  = 8'd32;  // SPACE
			 mensaje14[23] = 8'd32;  // SPACE
			 mensaje14[24] = 8'd32;  //	SPACE
			 mensaje14[25] = 8'd32;  // SPACE
			 mensaje14[26]  = 8'd32;  // SPACE
			 mensaje14[27]  = 8'd32;  // SPACE
			 mensaje14[28]  = 8'd32;  // SPACE
			 mensaje14[29]  = 8'd32;  // SPACE
			 mensaje14[30]  = 8'd32;  // SPACE
			 mensaje14[31]  = 8'd32;  // SPACE
			 mensaje14[32]  = 8'd32;  // SPACE
			 mensaje14[33]  = 8'd32;  // SPACE
			 mensaje14[34]  = 8'd32;  // SPACE
			 mensaje14[35]  = 8'd32;  // SPACE
			 mensaje14[36] = 8'd32;  // SPACE
			 mensaje14[37] = 8'd32;  // SPACE
			 mensaje14[38] = 8'd32;  // SPACE
			 mensaje14[39]  = 8'd32;  // SPACE
			 mensaje14[40]  = 8'd32;  // SPACE
			 mensaje14[41]  = 8'd32;  // SPACE
			 mensaje14[42]  = 8'd32;  // SPACE
			 mensaje14[43]  = 8'd32;  // SPACE
			 mensaje14[44]  = 8'd32;  // SPACE
			 mensaje14[45]  = 8'd32;  // SPACE
			 mensaje14[46]  = 8'd32;  // SPACE
			 mensaje14[47]  = 8'd32;  // SPACE
			 mensaje14[48]  = 8'd32;  // SPACE
			 mensaje14[49] = 8'd32;  // SPACE
			 mensaje14[50] = 8'd32;  // SPACE
			 mensaje14[51] = 8'd124;  // |
			 mensaje14[52] = MEMORYB[0];
			 mensaje14[53] = MEMORYB[1];
			 mensaje14[54] = MEMORYB[2];
			 mensaje14[55] = MEMORYB[3];
			 mensaje14[56] = MEMORYB[4];
			 mensaje14[57] = MEMORYB[5];
			 mensaje14[58] = MEMORYB[6];
			 mensaje14[59] = MEMORYB[7]; 
			 mensaje14[60]  = 8'd32;  // SPACE
			 mensaje14[61]  = 8'd124;  // |
			 mensaje14[62] = MEMORYH[0];
			 mensaje14[63] = MEMORYH[1];
			 mensaje14[64] = 8'd124;  // |
			 mensaje14[65]  = 8'd32;  // SPACE
			 mensaje14[66]  = 8'd32;  // SPACE
			 mensaje14[67]  = 8'd32;  // SPACE
			 mensaje14[68]  = 8'd32;  // SPACE
			 mensaje14[69]  = 8'd32;  // SPACE
			 mensaje14[70]  = 8'd124;  // |
			 mensaje14[71]  = 8'd32;  // SPACE
			 mensaje14[72]  = 8'd32;  // SPACE
			 mensaje14[73] = INSTRUCTIONMEM[0];
			 mensaje14[74] = INSTRUCTIONMEM[1];
			 mensaje14[75] = INSTRUCTIONMEM[2];
			 mensaje14[76] = INSTRUCTIONMEM[3]; 
			 mensaje14[77] = 8'd32;  // SPACE
			 mensaje14[78]  = 8'd124;  // |
			 mensaje14[79]  = 8'd32;  // SPACE
			 mensaje14[80] = INSTRUCTIONMEM[4];
			 mensaje14[81] = INSTRUCTIONMEM[5];
			 mensaje14[82] = INSTRUCTIONMEM[6];
			 mensaje14[83] = INSTRUCTIONMEM[7]; 
			 mensaje14[84]  = 8'd32;  // SPACE
			 mensaje14[85]  = 8'd32;  // SPACE
			 mensaje14[86]  = 8'd124;  // |
			 mensaje14[87]  = 8'd32;  // SPACE
			 
			 mensaje15[0]  = 8'd32;  // SPACE
			 mensaje15[1]  = 8'd124; // |
			 mensaje15[2]  = 8'd32;  // SPACE 
			 mensaje15[3] = REGISTER[0];
			 mensaje15[4] = REGISTER[1];
			 mensaje15[5] = REGISTER[2];
			 mensaje15[6] = REGISTER[3]; 
			 mensaje15[7]  = 8'd32;  // SPACE 
			 mensaje15[8]  = 8'd124;  // |
			 mensaje15[9]  = 8'd32;  // SPACE 
			 mensaje15[10] = REGISTER[4];
			 mensaje15[11] = REGISTER[5];
			 mensaje15[12] = REGISTER[6];
			 mensaje15[13] = REGISTER[7]; 
			 mensaje15[14]  = 8'd32;  // SPACE 
			 mensaje15[15]  = 8'd124; // |
			 mensaje15[16]  = 8'd32;  // SPACE
			 mensaje15[17]  = 8'd32;  // SPACE
			 mensaje15[18]  = 8'd32;  // SPACE
			 mensaje15[19]  = 8'd32;  // SPACE
			 mensaje15[20]  = 8'd32;  // SPACE
			 mensaje15[21]  = 8'd32;  // SPACE
			 mensaje15[22]  = 8'd32;  // SPACE
			 mensaje15[23] = 8'd32;  // SPACE
			 mensaje15[24] = 8'd32;  //	SPACE
			 mensaje15[25] = 8'd32;  // SPACE
			 mensaje15[26]  = 8'd32;  // SPACE
			 mensaje15[27]  = 8'd32;  // SPACE
			 mensaje15[28]  = 8'd32;  // SPACE
			 mensaje15[29]  = 8'd32;  // SPACE
			 mensaje15[30]  = 8'd32;  // SPACE
			 mensaje15[31]  = 8'd32;  // SPACE
			 mensaje15[32]  = 8'd32;  // SPACE
			 mensaje15[33]  = 8'd32;  // SPACE
			 mensaje15[34]  = 8'd32;  // SPACE
			 mensaje15[35]  = 8'd32;  // SPACE
			 mensaje15[36] = 8'd32;  // SPACE
			 mensaje15[37] = 8'd32;  // SPACE
			 mensaje15[38] = 8'd32;  // SPACE
			 mensaje15[39]  = 8'd32;  // SPACE
			 mensaje15[40]  = 8'd32;  // SPACE
			 mensaje15[41]  = 8'd32;  // SPACE
			 mensaje15[42]  = 8'd32;  // SPACE
			 mensaje15[43]  = 8'd32;  // SPACE
			 mensaje15[44]  = 8'd32;  // SPACE
			 mensaje15[45]  = 8'd32;  // SPACE
			 mensaje15[46]  = 8'd32;  // SPACE
			 mensaje15[47]  = 8'd32;  // SPACE
			 mensaje15[48]  = 8'd32;  // SPACE
			 mensaje15[49] = 8'd32;  // SPACE
			 mensaje15[50] = 8'd32;  // SPACE
			 mensaje15[51] = 8'd124;  // |
			 mensaje15[52] = MEMORYB[0];
			 mensaje15[53] = MEMORYB[1];
			 mensaje15[54] = MEMORYB[2];
			 mensaje15[55] = MEMORYB[3];
			 mensaje15[56] = MEMORYB[4];
			 mensaje15[57] = MEMORYB[5];
			 mensaje15[58] = MEMORYB[6];
			 mensaje15[59] = MEMORYB[7]; 
			 mensaje15[60]  = 8'd32;  // SPACE
			 mensaje15[61]  = 8'd124;  // |
			 mensaje15[62] = MEMORYH[0];
			 mensaje15[63] = MEMORYH[1];
			 mensaje15[64] = 8'd124;  // |
			 mensaje15[65]  = 8'd32;  // SPACE
			 mensaje15[66]  = 8'd32;  // SPACE
			 mensaje15[67]  = 8'd32;  // SPACE
			 mensaje15[68]  = 8'd32;  // SPACE
			 mensaje15[69]  = 8'd32;  // SPACE
			 mensaje15[70]  = 8'd124;  // |
			 mensaje15[71]  = 8'd32;  // SPACE
			 mensaje15[72]  = 8'd32;  // SPACE
			 mensaje15[73] = INSTRUCTIONMEM[0];
			 mensaje15[74] = INSTRUCTIONMEM[1];
			 mensaje15[75] = INSTRUCTIONMEM[2];
			 mensaje15[76] = INSTRUCTIONMEM[3]; 
			 mensaje15[77] = 8'd32;  // SPACE
			 mensaje15[78]  = 8'd124;  // |
			 mensaje15[79]  = 8'd32;  // SPACE
			 mensaje15[80] = INSTRUCTIONMEM[4];
			 mensaje15[81] = INSTRUCTIONMEM[5];
			 mensaje15[82] = INSTRUCTIONMEM[6];
			 mensaje15[83] = INSTRUCTIONMEM[7]; 
			 mensaje15[84]  = 8'd32;  // SPACE
			 mensaje15[85]  = 8'd32;  // SPACE
			 mensaje15[86]  = 8'd124;  // |
			 mensaje15[87]  = 8'd32;  // SPACE
			 
			 mensaje16[0]  = 8'd32;  // SPACE
			 mensaje16[1]  = 8'd124; // |
			 mensaje16[2]  = 8'd32;  // SPACE 
			 mensaje16[3] = REGISTER[0];
			 mensaje16[4] = REGISTER[1];
			 mensaje16[5] = REGISTER[2];
			 mensaje16[6] = REGISTER[3]; 
			 mensaje16[7]  = 8'd32;  // SPACE 
			 mensaje16[8]  = 8'd124;  // |
			 mensaje16[9]  = 8'd32;  // SPACE 
			 mensaje16[10] = REGISTER[4];
			 mensaje16[11] = REGISTER[5];
			 mensaje16[12] = REGISTER[6];
			 mensaje16[13] = REGISTER[7]; 
			 mensaje16[14]  = 8'd32;  // SPACE 
			 mensaje16[15]  = 8'd124; // |
			 mensaje16[16]  = 8'd32;  // SPACE
			 mensaje16[17]  = 8'd32;  // SPACE
			 mensaje16[18]  = 8'd32;  // SPACE
			 mensaje16[19]  = 8'd77;  // M
			 mensaje16[20]  = 8'd85;  // U
			 mensaje16[21]  = 8'd88;  // X
			 mensaje16[22]  = 8'd65;  // A
			 mensaje16[23] = 8'd32;  // SPACE
			 mensaje16[24] = 8'd79;  // O
			 mensaje16[25] = 8'd85;  // U
			 mensaje16[26]  = 8'd84;  // T
			 mensaje16[27]  = 8'd32;  // SPACE
			 mensaje16[28]  = 8'd61;  // =
			 mensaje16[29]  = 8'd32;  // SPACE
			 mensaje16[30] = MUXAOUT[0];
			 mensaje16[31] = MUXAOUT[1];
			 mensaje16[32] = MUXAOUT[2];
			 mensaje16[33] = MUXAOUT[3];
			 mensaje16[34] = MUXAOUT[4];
			 mensaje16[35] = MUXAOUT[5];
			 mensaje16[36] = MUXAOUT[6];
			 mensaje16[37] = MUXAOUT[7]; 
			 mensaje16[38] = 8'd32;  // SPACE
			 mensaje16[39]  = 8'd32;  // SPACE
			 mensaje16[40]  = 8'd65;  // A
			 mensaje16[41]  = 8'd76;  // L
			 mensaje16[42]  = 8'd85;  // U
			 mensaje16[43]  = 8'd65;  // A
			 mensaje16[44]  = 8'd83;  // S
			 mensaje16[45]  = 8'd82;  // R
			 mensaje16[46]  = 8'd67;  // C
			 mensaje16[47]  = 8'd61;  // =
			 mensaje16[48] = ALUASRC;
			 mensaje16[49] = 8'd32;  // SPACE
			 mensaje16[50] = 8'd32;  // SPACE
			 mensaje16[51] = 8'd124;  // |
			 mensaje16[52] = MEMORYB[0];
			 mensaje16[53] = MEMORYB[1];
			 mensaje16[54] = MEMORYB[2];
			 mensaje16[55] = MEMORYB[3];
			 mensaje16[56] = MEMORYB[4];
			 mensaje16[57] = MEMORYB[5];
			 mensaje16[58] = MEMORYB[6];
			 mensaje16[59] = MEMORYB[7]; 
			 mensaje16[60]  = 8'd32;  // SPACE
			 mensaje16[61]  = 8'd124;  // |
			 mensaje16[62] = MEMORYH[0];
			 mensaje16[63] = MEMORYH[1]; 
			 mensaje16[64] = 8'd124;  // |
			 mensaje16[65]  = 8'd32;  // SPACE
			 mensaje16[66]  = 8'd32;  // SPACE
			 mensaje16[67]  = 8'd32;  // SPACE
			 mensaje16[68]  = 8'd32;  // SPACE
			 mensaje16[69]  = 8'd32;  // SPACE
			 mensaje16[70]  = 8'd124;  // |
			 mensaje16[71]  = 8'd32;  // SPACE
			 mensaje16[72]  = 8'd32;  // SPACE
			 mensaje16[73] = INSTRUCTIONMEM[0];
			 mensaje16[74] = INSTRUCTIONMEM[1];
			 mensaje16[75] = INSTRUCTIONMEM[2];
			 mensaje16[76] = INSTRUCTIONMEM[3];
			 mensaje16[77] = 8'd32;  // SPACE
			 mensaje16[78]  = 8'd124;  // |
			 mensaje16[79]  = 8'd32;  // SPACE
			 mensaje16[80] = INSTRUCTIONMEM[4];
			 mensaje16[81] = INSTRUCTIONMEM[5];
			 mensaje16[82] = INSTRUCTIONMEM[6];
			 mensaje16[83] = INSTRUCTIONMEM[7]; 
			 mensaje16[84]  = 8'd32;  // SPACE
			 mensaje16[85]  = 8'd32;  // SPACE
			 mensaje16[86]  = 8'd124;  // |
			 mensaje16[87]  = 8'd32;  // SPACE
			 
			 mensaje17[0]  = 8'd32;  // SPACE
			 mensaje17[1]  = 8'd124; // |
			 mensaje17[2]  = 8'd32;  // SPACE 
			 mensaje17[3] = REGISTER[0];
			 mensaje17[4] = REGISTER[1];
			 mensaje17[5] = REGISTER[2];
			 mensaje17[6] = REGISTER[3]; 
			 mensaje17[7]  = 8'd32;  // SPACE 
			 mensaje17[8]  = 8'd124;  // |
			 mensaje17[9]  = 8'd32;  // SPACE 
			 mensaje17[10] = REGISTER[4];
			 mensaje17[11] = REGISTER[5];
			 mensaje17[12] = REGISTER[6];
			 mensaje17[13] = REGISTER[7]; 
			 mensaje17[14]  = 8'd32;  // SPACE 
			 mensaje17[15]  = 8'd124; // |
			 mensaje17[16]  = 8'd32;  // SPACE
			 mensaje17[17]  = 8'd32;  // SPACE
			 mensaje17[18]  = 8'd32;  // SPACE
			 mensaje17[19]  = 8'd32;  // SPACE
			 mensaje17[20]  = 8'd32;  // SPACE
			 mensaje17[21]  = 8'd32;  // SPACE
			 mensaje17[22]  = 8'd32;  // SPACE
			 mensaje17[23] = 8'd32;  // SPACE
			 mensaje17[24] = 8'd32;  //	SPACE
			 mensaje17[25] = 8'd32;  // SPACE
			 mensaje17[26]  = 8'd32;  // SPACE
			 mensaje17[27]  = 8'd32;  // SPACE
			 mensaje17[28]  = 8'd32;  // SPACE
			 mensaje17[29]  = 8'd32;  // SPACE
			 mensaje17[30]  = 8'd32;  // SPACE
			 mensaje17[31]  = 8'd32;  // SPACE
			 mensaje17[32]  = 8'd32;  // SPACE
			 mensaje17[33]  = 8'd32;  // SPACE
			 mensaje17[34]  = 8'd32;  // SPACE
			 mensaje17[35]  = 8'd32;  // SPACE
			 mensaje17[36] = 8'd32;  // SPACE
			 mensaje17[37] = 8'd32;  // SPACE
			 mensaje17[38] = 8'd32;  // SPACE
			 mensaje17[39]  = 8'd32;  // SPACE
			 mensaje17[40]  = 8'd32;  // SPACE
			 mensaje17[41]  = 8'd32;  // SPACE
			 mensaje17[42]  = 8'd32;  // SPACE
			 mensaje17[43]  = 8'd32;  // SPACE
			 mensaje17[44]  = 8'd32;  // SPACE
			 mensaje17[45]  = 8'd32;  // SPACE
			 mensaje17[46]  = 8'd32;  // SPACE
			 mensaje17[47]  = 8'd32;  // SPACE
			 mensaje17[48]  = 8'd32;  // SPACE
			 mensaje17[49] = 8'd32;  // SPACE
			 mensaje17[50] = 8'd32;  // SPACE
			 mensaje17[51] = 8'd124;  // |
			 mensaje17[52] = MEMORYB[0];
			 mensaje17[53] = MEMORYB[1];
			 mensaje17[54] = MEMORYB[2];
			 mensaje17[55] = MEMORYB[3];
			 mensaje17[56] = MEMORYB[4];
			 mensaje17[57] = MEMORYB[5];
			 mensaje17[58] = MEMORYB[6];
			 mensaje17[59] = MEMORYB[7]; 
			 mensaje17[60]  = 8'd32;  // SPACE
			 mensaje17[61]  = 8'd124;  // |
			 mensaje17[62] = MEMORYH[0];
			 mensaje17[63] = MEMORYH[1];
			 mensaje17[64] = 8'd124;  // |
			 mensaje17[65]  = 8'd32;  // SPACE
			 mensaje17[66]  = 8'd32;  // SPACE
			 mensaje17[67]  = 8'd32;  // SPACE
			 mensaje17[68]  = 8'd32;  // SPACE
			 mensaje17[69]  = 8'd32;  // SPACE
			 mensaje17[70]  = 8'd124;  // |
			 mensaje17[71]  = 8'd32;  // SPACE
			 mensaje17[72]  = 8'd32;  // SPACE
			 mensaje17[73] = INSTRUCTIONMEM[0];
			 mensaje17[74] = INSTRUCTIONMEM[1];
			 mensaje17[75] = INSTRUCTIONMEM[2];
			 mensaje17[76] = INSTRUCTIONMEM[3]; 
			 mensaje17[77] = 8'd32;  // SPACE
			 mensaje17[78]  = 8'd124;  // |
			 mensaje17[79]  = 8'd32;  // SPACE
			 mensaje17[80] = INSTRUCTIONMEM[4];
			 mensaje17[81] = INSTRUCTIONMEM[5];
			 mensaje17[82] = INSTRUCTIONMEM[6];
			 mensaje17[83] = INSTRUCTIONMEM[7]; 
			 mensaje17[84]  = 8'd32;  // SPACE
			 mensaje17[85]  = 8'd32;  // SPACE
			 mensaje17[86]  = 8'd124;  // |
			 mensaje17[87]  = 8'd32;  // SPACE
			 
			 mensaje18[0]  = 8'd32;  // SPACE
			 mensaje18[1]  = 8'd124; // |
			 mensaje18[2]  = 8'd32;  // SPACE 
			 mensaje18[3] = REGISTER[0];
			 mensaje18[4] = REGISTER[1];
			 mensaje18[5] = REGISTER[2];
			 mensaje18[6] = REGISTER[3]; 
			 mensaje18[7]  = 8'd32;  // SPACE 
			 mensaje18[8]  = 8'd124;  // |
			 mensaje18[9]  = 8'd32;  // SPACE 
			 mensaje18[10] = REGISTER[4];
			 mensaje18[11] = REGISTER[5];
			 mensaje18[12] = REGISTER[6];
			 mensaje18[13] = REGISTER[7]; 
			 mensaje18[14]  = 8'd32;  // SPACE 
			 mensaje18[15]  = 8'd124; // |
			 mensaje18[16]  = 8'd32;  // SPACE
			 mensaje18[17]  = 8'd32;  // SPACE
			 mensaje18[18]  = 8'd32;  // SPACE
			 mensaje18[19]  = 8'd77;  // M
			 mensaje18[20]  = 8'd85;  // U
			 mensaje18[21]  = 8'd88;  // X
			 mensaje18[22]  = 8'd66;  // B
			 mensaje18[23] = 8'd32;  // SPACE
			 mensaje18[24] = 8'd79;  // O
			 mensaje18[25] = 8'd85;  // U
			 mensaje18[26]  = 8'd84;  // T
			 mensaje18[27]  = 8'd32;  // SPACE
			 mensaje18[28]  = 8'd61;  // =
			 mensaje18[29]  = 8'd32;  // SPACE
			 mensaje18[30] = MUXBOUT[0];
			 mensaje18[31] = MUXBOUT[1];
			 mensaje18[32] = MUXBOUT[2];
			 mensaje18[33] = MUXBOUT[3];
			 mensaje18[34] = MUXBOUT[4];
			 mensaje18[35] = MUXBOUT[5];
			 mensaje18[36] = MUXBOUT[6];
			 mensaje18[37] = MUXBOUT[7]; 
			 mensaje18[38] = 8'd32;  // SPACE
			 mensaje18[39]  = 8'd32;  // SPACE
			 mensaje18[40]  = 8'd65;  // A
			 mensaje18[41]  = 8'd76;  // L
			 mensaje18[42]  = 8'd85;  // U
			 mensaje18[43]  = 8'd66;  // B
			 mensaje18[44]  = 8'd83;  // S
			 mensaje18[45]  = 8'd82;  // R
			 mensaje18[46]  = 8'd67;  // C
			 mensaje18[47]  = 8'd61;  // =
			 mensaje18[48] = ALUBSRC; 
			 mensaje18[49] = 8'd32;  // SPACE
			 mensaje18[50] = 8'd32;  // SPACE
			 mensaje18[51] = 8'd124;  // |
			 mensaje18[52] = MEMORYB[0];
			 mensaje18[53] = MEMORYB[1];
			 mensaje18[54] = MEMORYB[2];
			 mensaje18[55] = MEMORYB[3];
			 mensaje18[56] = MEMORYB[4];
			 mensaje18[57] = MEMORYB[5];
			 mensaje18[58] = MEMORYB[6];
			 mensaje18[59] = MEMORYB[7]; 
			 mensaje18[60]  = 8'd32;  // SPACE
			 mensaje18[61]  = 8'd124;  // |
			 mensaje18[62] = MEMORYH[0];
			 mensaje18[63] = MEMORYH[1]; 
			 mensaje18[64] = 8'd124;  // |
			 mensaje18[65]  = 8'd32;  // SPACE
			 mensaje18[66]  = 8'd32;  // SPACE
			 mensaje18[67]  = 8'd32;  // SPACE
			 mensaje18[68]  = 8'd32;  // SPACE
			 mensaje18[69]  = 8'd32;  // SPACE
			 mensaje18[70]  = 8'd124;  // |
			 mensaje18[71]  = 8'd32;  // SPACE
			 mensaje18[72]  = 8'd32;  // SPACE
			 mensaje18[73] = INSTRUCTIONMEM[0];
			 mensaje18[74] = INSTRUCTIONMEM[1];
			 mensaje18[75] = INSTRUCTIONMEM[2];
			 mensaje18[76] = INSTRUCTIONMEM[3];
			 mensaje18[77] = 8'd32;  // SPACE
			 mensaje18[78]  = 8'd124;  // |
			 mensaje18[79]  = 8'd32;  // SPACE
			 mensaje18[80] = INSTRUCTIONMEM[4];
			 mensaje18[81] = INSTRUCTIONMEM[5];
			 mensaje18[82] = INSTRUCTIONMEM[6];
			 mensaje18[83] = INSTRUCTIONMEM[7]; 
			 mensaje18[84]  = 8'd32;  // SPACE
			 mensaje18[85]  = 8'd32;  // SPACE
			 mensaje18[86]  = 8'd124;  // |
			 mensaje18[87]  = 8'd32;  // SPACE
			 
			 mensaje19[0]  = 8'd32;  // SPACE
			 mensaje19[1]  = 8'd124; // |
			 mensaje19[2]  = 8'd32;  // SPACE 
			 mensaje19[3] = REGISTER[0];
			 mensaje19[4] = REGISTER[1];
			 mensaje19[5] = REGISTER[2];
			 mensaje19[6] = REGISTER[3]; 
			 mensaje19[7]  = 8'd32;  // SPACE 
			 mensaje19[8]  = 8'd124;  // |
			 mensaje19[9]  = 8'd32;  // SPACE 
			 mensaje19[10] = REGISTER[4];
			 mensaje19[11] = REGISTER[5];
			 mensaje19[12] = REGISTER[6];
			 mensaje19[13] = REGISTER[7]; 
			 mensaje19[14]  = 8'd32;  // SPACE 
			 mensaje19[15]  = 8'd124; // |
			 mensaje19[16]  = 8'd32;  // SPACE
			 mensaje19[17]  = 8'd32;  // SPACE
			 mensaje19[18]  = 8'd32;  // SPACE
			 mensaje19[19]  = 8'd32;  // SPACE
			 mensaje19[20]  = 8'd32;  // SPACE
			 mensaje19[21]  = 8'd32;  // SPACE
			 mensaje19[22]  = 8'd32;  // SPACE
			 mensaje19[23] = 8'd32;  // SPACE
			 mensaje19[24] = 8'd32;  //	SPACE
			 mensaje19[25] = 8'd32;  // SPACE
			 mensaje19[26]  = 8'd32;  // SPACE
			 mensaje19[27]  = 8'd32;  // SPACE
			 mensaje19[28]  = 8'd32;  // SPACE
			 mensaje19[29]  = 8'd32;  // SPACE
			 mensaje19[30]  = 8'd32;  // SPACE
			 mensaje19[31]  = 8'd32;  // SPACE
			 mensaje19[32]  = 8'd32;  // SPACE
			 mensaje19[33]  = 8'd32;  // SPACE
			 mensaje19[34]  = 8'd32;  // SPACE
			 mensaje19[35]  = 8'd32;  // SPACE
			 mensaje19[36] = 8'd32;  // SPACE
			 mensaje19[37] = 8'd32;  // SPACE
			 mensaje19[38] = 8'd32;  // SPACE
			 mensaje19[39]  = 8'd32;  // SPACE
			 mensaje19[40]  = 8'd32;  // SPACE
			 mensaje19[41]  = 8'd32;  // SPACE
			 mensaje19[42]  = 8'd32;  // SPACE
			 mensaje19[43]  = 8'd32;  // SPACE
			 mensaje19[44]  = 8'd32;  // SPACE
			 mensaje19[45]  = 8'd32;  // SPACE
			 mensaje19[46]  = 8'd32;  // SPACE
			 mensaje19[47]  = 8'd32;  // SPACE
			 mensaje19[48]  = 8'd32;  // SPACE
			 mensaje19[49] = 8'd32;  // SPACE
			 mensaje19[50] = 8'd32;  // SPACE
			 mensaje19[51] = 8'd124;  // |
			 mensaje19[52] = MEMORYB[0];
			 mensaje19[53] = MEMORYB[1];
			 mensaje19[54] = MEMORYB[2];
			 mensaje19[55] = MEMORYB[3];
			 mensaje19[56] = MEMORYB[4];
			 mensaje19[57] = MEMORYB[5];
			 mensaje19[58] = MEMORYB[6];
			 mensaje19[59] = MEMORYB[7]; 
			 mensaje19[60]  = 8'd32;  // SPACE
			 mensaje19[61]  = 8'd124;  // |
			 mensaje19[62] = MEMORYH[0];
			 mensaje19[63] = MEMORYH[1];
			 mensaje19[64] = 8'd124;  // |
			 mensaje19[65]  = 8'd32;  // SPACE
			 mensaje19[66]  = 8'd32;  // SPACE
			 mensaje19[67]  = 8'd32;  // SPACE
			 mensaje19[68]  = 8'd32;  // SPACE
			 mensaje19[69]  = 8'd32;  // SPACE
			 mensaje19[70]  = 8'd124;  // |
			 mensaje19[71]  = 8'd32;  // SPACE
			 mensaje19[72]  = 8'd32;  // SPACE
			 mensaje19[73] = INSTRUCTIONMEM[0];
			 mensaje19[74] = INSTRUCTIONMEM[1];
			 mensaje19[75] = INSTRUCTIONMEM[2];
			 mensaje19[76] = INSTRUCTIONMEM[3]; 
			 mensaje19[77] = 8'd32;  // SPACE
			 mensaje19[78]  = 8'd124;  // |
			 mensaje19[79]  = 8'd32;  // SPACE
			 mensaje19[80] = INSTRUCTIONMEM[4];
			 mensaje19[81] = INSTRUCTIONMEM[5];
			 mensaje19[82] = INSTRUCTIONMEM[6];
			 mensaje19[83] = INSTRUCTIONMEM[7]; 
			 mensaje19[84]  = 8'd32;  // SPACE
			 mensaje19[85]  = 8'd32;  // SPACE
			 mensaje19[86]  = 8'd124;  // |
			 mensaje19[87]  = 8'd32;  // SPACE
			 
			 mensaje20[0]  = 8'd32;  // SPACE
			 mensaje20[1]  = 8'd124; // |
			 mensaje20[2]  = 8'd32;  // SPACE 
			 mensaje20[3] = REGISTER[0];
			 mensaje20[4] = REGISTER[1];
			 mensaje20[5] = REGISTER[2];
			 mensaje20[6] = REGISTER[3]; 
			 mensaje20[7]  = 8'd32;  // SPACE 
			 mensaje20[8]  = 8'd124;  // |
			 mensaje20[9]  = 8'd32;  // SPACE 
			 mensaje20[10] = REGISTER[4];
			 mensaje20[11] = REGISTER[5];
			 mensaje20[12] = REGISTER[6];
			 mensaje20[13] = REGISTER[7]; 
			 mensaje20[14]  = 8'd32;  // SPACE 
			 mensaje20[15]  = 8'd124; // |
			 mensaje20[16]  = 8'd32;  // SPACE
			 mensaje20[17]  = 8'd32;  // SPACE
			 mensaje20[18]  = 8'd32;  // SPACE
			 mensaje20[19]  = 8'd32;  // SPACE
			 mensaje20[20]  = 8'd32;  // SPACE
			 mensaje20[21]  = 8'd32;  // SPACE
			 mensaje20[22]  = 8'd32;  // SPACE
			 mensaje20[23] = 8'd32;  // SPACE
			 mensaje20[24] = 8'd32;  //	SPACE
			 mensaje20[25] = 8'd32;  // SPACE
			 mensaje20[26]  = 8'd32;  // SPACE
			 mensaje20[27]  = 8'd32;  // SPACE
			 mensaje20[28]  = 8'd32;  // SPACE
			 mensaje20[29]  = 8'd32;  // SPACE
			 mensaje20[30]  = 8'd32;  // SPACE
			 mensaje20[31]  = 8'd32;  // SPACE
			 mensaje20[32]  = 8'd32;  // SPACE
			 mensaje20[33]  = 8'd32;  // SPACE
			 mensaje20[34]  = 8'd32;  // SPACE
			 mensaje20[35]  = 8'd32;  // SPACE
			 mensaje20[36] = 8'd32;  // SPACE
			 mensaje20[37] = 8'd32;  // SPACE
			 mensaje20[38] = 8'd32;  // SPACE
			 mensaje20[39]  = 8'd32;  // SPACE
			 mensaje20[40]  = 8'd32;  // SPACE
			 mensaje20[41]  = 8'd32;  // SPACE
			 mensaje20[42]  = 8'd32;  // SPACE
			 mensaje20[43]  = 8'd32;  // SPACE
			 mensaje20[44]  = 8'd32;  // SPACE
			 mensaje20[45]  = 8'd32;  // SPACE
			 mensaje20[46]  = 8'd32;  // SPACE
			 mensaje20[47]  = 8'd32;  // SPACE
			 mensaje20[48]  = 8'd32;  // SPACE
			 mensaje20[49] = 8'd32;  // SPACE
			 mensaje20[50] = 8'd32;  // SPACE
			 mensaje20[51] = 8'd124;  // |
			 mensaje20[52] = MEMORYB[0];
			 mensaje20[53] = MEMORYB[1];
			 mensaje20[54] = MEMORYB[2];
			 mensaje20[55] = MEMORYB[3];
			 mensaje20[56] = MEMORYB[4];
			 mensaje20[57] = MEMORYB[5];
			 mensaje20[58] = MEMORYB[6];
			 mensaje20[59] = MEMORYB[7]; 
			 mensaje20[60]  = 8'd32;  // SPACE
			 mensaje20[61]  = 8'd124;  // |
			 mensaje20[62] = MEMORYH[0];
			 mensaje20[63] = MEMORYH[1];
			 mensaje20[64] = 8'd124;  // |
			 mensaje20[65]  = 8'd32;  // SPACE
			 mensaje20[66]  = 8'd32;  // SPACE
			 mensaje20[67]  = 8'd32;  // SPACE
			 mensaje20[68]  = 8'd32;  // SPACE
			 mensaje20[69]  = 8'd32;  // SPACE
			 mensaje20[70]  = 8'd124;  // |
			 mensaje20[71]  = 8'd32;  // SPACE
			 mensaje20[72]  = 8'd32;  // SPACE
			 mensaje20[73] = INSTRUCTIONMEM[0];
			 mensaje20[74] = INSTRUCTIONMEM[1];
			 mensaje20[75] = INSTRUCTIONMEM[2];
			 mensaje20[76] = INSTRUCTIONMEM[3]; 
			 mensaje20[77] = 8'd32;  // SPACE
			 mensaje20[78]  = 8'd124;  // |
			 mensaje20[79]  = 8'd32;  // SPACE
			 mensaje20[80] = INSTRUCTIONMEM[4];
			 mensaje20[81] = INSTRUCTIONMEM[5];
			 mensaje20[82] = INSTRUCTIONMEM[6];
			 mensaje20[83] = INSTRUCTIONMEM[7]; 
			 mensaje20[84]  = 8'd32;  // SPACE
			 mensaje20[85]  = 8'd32;  // SPACE
			 mensaje20[86]  = 8'd124;  // |
			 mensaje20[87]  = 8'd32;  // SPACE
			 
			 mensaje21[0]  = 8'd32;  // SPACE
			 mensaje21[1]  = 8'd124; // |
			 mensaje21[2]  = 8'd32;  // SPACE 
			 mensaje21[3] = REGISTER[0];
			 mensaje21[4] = REGISTER[1];
			 mensaje21[5] = REGISTER[2];
			 mensaje21[6] = REGISTER[3]; 
			 mensaje21[7]  = 8'd32;  // SPACE 
			 mensaje21[8]  = 8'd124;  // |
			 mensaje21[9]  = 8'd32;  // SPACE 
			 mensaje21[10] = REGISTER[4];
			 mensaje21[11] = REGISTER[5];
			 mensaje21[12] = REGISTER[6];
			 mensaje21[13] = REGISTER[7]; 
			 mensaje21[14]  = 8'd32;  // SPACE 
			 mensaje21[15]  = 8'd124; // |
			 mensaje21[16]  = 8'd32;  // SPACE
			 mensaje21[17]  = 8'd32;  // SPACE
			 mensaje21[18]  = 8'd32;  // SPACE
			 mensaje21[19]  = 8'd32;  // SPACE
			 mensaje21[20]  = 8'd32;  // SPACE
			 mensaje21[21]  = 8'd32;  // SPACE
			 mensaje21[22]  = 8'd32;  // SPACE
			 mensaje21[23] = 8'd32;  // SPACE
			 mensaje21[24] = 8'd32;  //	SPACE
			 mensaje21[25] = 8'd32;  // SPACE
			 mensaje21[26]  = 8'd32;  // SPACE
			 mensaje21[27]  = 8'd32;  // SPACE
			 mensaje21[28]  = 8'd32;  // SPACE
			 mensaje21[29]  = 8'd32;  // SPACE
			 mensaje21[30]  = 8'd32;  // SPACE
			 mensaje21[31]  = 8'd32;  // SPACE
			 mensaje21[32]  = 8'd32;  // SPACE
			 mensaje21[33]  = 8'd32;  // SPACE
			 mensaje21[34]  = 8'd32;  // SPACE
			 mensaje21[35]  = 8'd32;  // SPACE
			 mensaje21[36] = 8'd32;  // SPACE
			 mensaje21[37] = 8'd32;  // SPACE
			 mensaje21[38] = 8'd32;  // SPACE
			 mensaje21[39]  = 8'd32;  // SPACE
			 mensaje21[40]  = 8'd32;  // SPACE
			 mensaje21[41]  = 8'd32;  // SPACE
			 mensaje21[42]  = 8'd32;  // SPACE
			 mensaje21[43]  = 8'd32;  // SPACE
			 mensaje21[44]  = 8'd32;  // SPACE
			 mensaje21[45]  = 8'd32;  // SPACE
			 mensaje21[46]  = 8'd32;  // SPACE
			 mensaje21[47]  = 8'd32;  // SPACE
			 mensaje21[48]  = 8'd32;  // SPACE
			 mensaje21[49] = 8'd32;  // SPACE
			 mensaje21[50] = 8'd32;  // SPACE
			 mensaje21[51] = 8'd124;  // |
			 mensaje21[52] = MEMORYB[0];
			 mensaje21[53] = MEMORYB[1];
			 mensaje21[54] = MEMORYB[2];
			 mensaje21[55] = MEMORYB[3];
			 mensaje21[56] = MEMORYB[4];
			 mensaje21[57] = MEMORYB[5];
			 mensaje21[58] = MEMORYB[6];
			 mensaje21[59] = MEMORYB[7]; 
			 mensaje21[60]  = 8'd32;  // SPACE
			 mensaje21[61]  = 8'd124;  // |
			 mensaje21[62] = MEMORYH[0];
			 mensaje21[63] = MEMORYH[1];
			 mensaje21[64] = 8'd124;  // |
			 mensaje21[65]  = 8'd32;  // SPACE
			 mensaje21[66]  = 8'd32;  // SPACE
			 mensaje21[67]  = 8'd32;  // SPACE
			 mensaje21[68]  = 8'd32;  // SPACE
			 mensaje21[69]  = 8'd32;  // SPACE
			 mensaje21[70]  = 8'd124;  // |
			 mensaje21[71]  = 8'd32;  // SPACE
			 mensaje21[72]  = 8'd32;  // SPACE
			 mensaje21[73] = INSTRUCTIONMEM[0];
			 mensaje21[74] = INSTRUCTIONMEM[1];
			 mensaje21[75] = INSTRUCTIONMEM[2];
			 mensaje21[76] = INSTRUCTIONMEM[3]; 
			 mensaje21[77] = 8'd32;  // SPACE
			 mensaje21[78]  = 8'd124;  // |
			 mensaje21[79]  = 8'd32;  // SPACE
			 mensaje21[80] = INSTRUCTIONMEM[4];
			 mensaje21[81] = INSTRUCTIONMEM[5];
			 mensaje21[82] = INSTRUCTIONMEM[6];
			 mensaje21[83] = INSTRUCTIONMEM[7]; 
			 mensaje21[84]  = 8'd32;  // SPACE
			 mensaje21[85]  = 8'd32;  // SPACE
			 mensaje21[86]  = 8'd124;  // |
			 mensaje21[87]  = 8'd32;  // SPACE
			 
			 mensaje22[0]  = 8'd32;  // SPACE
			 mensaje22[1]  = 8'd124; // |
			 mensaje22[2]  = 8'd32;  // SPACE 
			 mensaje22[3] = REGISTER[0];
			 mensaje22[4] = REGISTER[1];
			 mensaje22[5] = REGISTER[2];
			 mensaje22[6] = REGISTER[3];
			 mensaje22[7]  = 8'd32;  // SPACE 
			 mensaje22[8]  = 8'd124;  // |
			 mensaje22[9]  = 8'd32;  // SPACE 
			 mensaje22[10] = REGISTER[4];
			 mensaje22[11] = REGISTER[5];
			 mensaje22[12] = REGISTER[6];
			 mensaje22[13] = REGISTER[7]; 
			 mensaje22[14]  = 8'd32;  // SPACE 
			 mensaje22[15]  = 8'd124; // |
			 mensaje22[16]  = 8'd32;  // SPACE
			 mensaje22[17]  = 8'd32;  // SPACE
			 mensaje22[18]  = 8'd32;  // SPACE
			 mensaje22[19]  = 8'd82;  // R
			 mensaje22[20]  = 8'd85;  // U
			 mensaje22[21]  = 8'd68;  // D
			 mensaje22[22]  = 8'd65;  // A
			 mensaje22[23] = 8'd84;  // T
			 mensaje22[24] = 8'd65;  // A
			 mensaje22[25] = 8'd87;  // W
			 mensaje22[26]  = 8'd82;  // R
			 mensaje22[27]  = 8'd83;  // S
			 mensaje22[28]  = 8'd82;  // R
			 mensaje22[29]  = 8'd67;  // C
			 mensaje22[30]  = 8'd61;  // =
			 mensaje22[31] = RUDATAWRSRC[0];
			 mensaje22[32] = RUDATAWRSRC[1]; 
			 mensaje22[33]  = 8'd32;  // SPACE
			 mensaje22[34]  = 8'd32;  // SPACE
			 mensaje22[35]  = 8'd32;  // SPACE
			 mensaje22[36] = 8'd32;  // SPACE
			 mensaje22[37] = 8'd32;  // SPACE
			 mensaje22[38] = 8'd32;  // SPACE
			 mensaje22[39]  = 8'd32;  // SPACE
			 mensaje22[40]  = 8'd32;  // SPACE
			 mensaje22[41]  = 8'd32;  // SPACE
			 mensaje22[42]  = 8'd32;  // SPACE
			 mensaje22[43]  = 8'd32;  // SPACE
			 mensaje22[44]  = 8'd32;  // SPACE
			 mensaje22[45]  = 8'd32;  // SPACE
			 mensaje22[46]  = 8'd32;  // SPACE
			 mensaje22[47]  = 8'd32;  // SPACE
			 mensaje22[48]  = 8'd32;  // SPACE
			 mensaje22[49] = 8'd32;  // SPACE
			 mensaje22[50] = 8'd32;  // SPACE
			 mensaje22[51] = 8'd124;  // |
			 mensaje22[52] = MEMORYB[0];
			 mensaje22[53] = MEMORYB[1];
			 mensaje22[54] = MEMORYB[2];
			 mensaje22[55] = MEMORYB[3];
			 mensaje22[56] = MEMORYB[4];
			 mensaje22[57] = MEMORYB[5];
			 mensaje22[58] = MEMORYB[6];
			 mensaje22[59] = MEMORYB[7]; 
			 mensaje22[60]  = 8'd32;  // SPACE
			 mensaje22[61]  = 8'd124;  // |
			 mensaje22[62] = MEMORYH[0];
			 mensaje22[63] = MEMORYH[1]; 
			 mensaje22[64] = 8'd124;  // |
			 mensaje22[65]  = 8'd32;  // SPACE
			 mensaje22[66]  = 8'd32;  // SPACE
			 mensaje22[67]  = 8'd32;  // SPACE
			 mensaje22[68]  = 8'd32;  // SPACE
			 mensaje22[69]  = 8'd32;  // SPACE
			 mensaje22[70]  = 8'd124;  // |
			 mensaje22[71]  = 8'd32;  // SPACE
			 mensaje22[72]  = 8'd32;  // SPACE
			 mensaje22[73] = INSTRUCTIONMEM[0];
			 mensaje22[74] = INSTRUCTIONMEM[1];
			 mensaje22[75] = INSTRUCTIONMEM[2];
			 mensaje22[76] = INSTRUCTIONMEM[3];
			 mensaje22[77] = 8'd32;  // SPACE
			 mensaje22[78]  = 8'd124;  // |
			 mensaje22[79]  = 8'd32;  // SPACE
			 mensaje22[80] = INSTRUCTIONMEM[4];
			 mensaje22[81] = INSTRUCTIONMEM[5];
			 mensaje22[82] = INSTRUCTIONMEM[6];
			 mensaje22[83] = INSTRUCTIONMEM[7];  
			 mensaje22[84]  = 8'd32;  // SPACE
			 mensaje22[85]  = 8'd32;  // SPACE
			 mensaje22[86]  = 8'd124;  // |
			 mensaje22[87]  = 8'd32;  // SPACE
			 
			 mensaje23[0]  = 8'd32;  // SPACE
			 mensaje23[1]  = 8'd124; // |
			 mensaje23[2]  = 8'd32;  // SPACE 
			 mensaje23[3] = REGISTER[0];
			 mensaje23[4] = REGISTER[1];
			 mensaje23[5] = REGISTER[2];
			 mensaje23[6] = REGISTER[3]; 
			 mensaje23[7]  = 8'd32;  // SPACE 
			 mensaje23[8]  = 8'd124;  // |
			 mensaje23[9]  = 8'd32;  // SPACE 
			 mensaje23[10] = REGISTER[4];
			 mensaje23[11] = REGISTER[5];
			 mensaje23[12] = REGISTER[6];
			 mensaje23[13] = REGISTER[7]; 
			 mensaje23[14]  = 8'd32;  // SPACE 
			 mensaje23[15]  = 8'd124; // |
			 mensaje23[16]  = 8'd32;  // SPACE
			 mensaje23[17]  = 8'd32;  // SPACE
			 mensaje23[18]  = 8'd32;  // SPACE
			 mensaje23[19]  = 8'd32;  // SPACE
			 mensaje23[20]  = 8'd32;  // SPACE
			 mensaje23[21]  = 8'd32;  // SPACE
			 mensaje23[22]  = 8'd32;  // SPACE
			 mensaje23[23] = 8'd32;  // SPACE
			 mensaje23[24] = 8'd32;  //	SPACE
			 mensaje23[25] = 8'd32;  // SPACE
			 mensaje23[26]  = 8'd32;  // SPACE
			 mensaje23[27]  = 8'd32;  // SPACE
			 mensaje23[28]  = 8'd32;  // SPACE
			 mensaje23[29]  = 8'd32;  // SPACE
			 mensaje23[30]  = 8'd32;  // SPACE
			 mensaje23[31]  = 8'd32;  // SPACE
			 mensaje23[32]  = 8'd32;  // SPACE
			 mensaje23[33]  = 8'd32;  // SPACE
			 mensaje23[34]  = 8'd32;  // SPACE
			 mensaje23[35]  = 8'd32;  // SPACE
			 mensaje23[36] = 8'd32;  // SPACE
			 mensaje23[37] = 8'd32;  // SPACE
			 mensaje23[38] = 8'd32;  // SPACE
			 mensaje23[39]  = 8'd32;  // SPACE
			 mensaje23[40]  = 8'd32;  // SPACE
			 mensaje23[41]  = 8'd32;  // SPACE
			 mensaje23[42]  = 8'd32;  // SPACE
			 mensaje23[43]  = 8'd32;  // SPACE
			 mensaje23[44]  = 8'd32;  // SPACE
			 mensaje23[45]  = 8'd32;  // SPACE
			 mensaje23[46]  = 8'd32;  // SPACE
			 mensaje23[47]  = 8'd32;  // SPACE
			 mensaje23[48]  = 8'd32;  // SPACE
			 mensaje23[49] = 8'd32;  // SPACE
			 mensaje23[50] = 8'd32;  // SPACE
			 mensaje23[51] = 8'd124;  // |
			 mensaje23[52] = MEMORYB[0];
			 mensaje23[53] = MEMORYB[1];
			 mensaje23[54] = MEMORYB[2];
			 mensaje23[55] = MEMORYB[3];
			 mensaje23[56] = MEMORYB[4];
			 mensaje23[57] = MEMORYB[5];
			 mensaje23[58] = MEMORYB[6];
			 mensaje23[59] = MEMORYB[7]; 
			 mensaje23[60]  = 8'd32;  // SPACE
			 mensaje23[61]  = 8'd124;  // |
			 mensaje23[62] = MEMORYH[0];
			 mensaje23[63] = MEMORYH[1];
			 mensaje23[64] = 8'd124;  // |
			 mensaje23[65]  = 8'd32;  // SPACE
			 mensaje23[66]  = 8'd32;  // SPACE
			 mensaje23[67]  = 8'd32;  // SPACE
			 mensaje23[68]  = 8'd32;  // SPACE
			 mensaje23[69]  = 8'd32;  // SPACE
			 mensaje23[70]  = 8'd124;  // |
			 mensaje23[71]  = 8'd32;  // SPACE
			 mensaje23[72]  = 8'd32;  // SPACE
			 mensaje23[73] = INSTRUCTIONMEM[0];
			 mensaje23[74] = INSTRUCTIONMEM[1];
			 mensaje23[75] = INSTRUCTIONMEM[2];
			 mensaje23[76] = INSTRUCTIONMEM[3]; 
			 mensaje23[77] = 8'd32;  // SPACE
			 mensaje23[78]  = 8'd124;  // |
			 mensaje23[79]  = 8'd32;  // SPACE
			 mensaje23[80] = INSTRUCTIONMEM[4];
			 mensaje23[81] = INSTRUCTIONMEM[5];
			 mensaje23[82] = INSTRUCTIONMEM[6];
			 mensaje23[83] = INSTRUCTIONMEM[7]; 
			 mensaje23[84]  = 8'd32;  // SPACE
			 mensaje23[85]  = 8'd32;  // SPACE
			 mensaje23[86]  = 8'd124;  // |
			 mensaje23[87]  = 8'd32;  // SPACE
			 
			 mensaje24[0]  = 8'd32;  // SPACE
			 mensaje24[1]  = 8'd124; // |
			 mensaje24[2]  = 8'd32;  // SPACE 
			 mensaje24[3] = REGISTER[0];
			 mensaje24[4] = REGISTER[1];
			 mensaje24[5] = REGISTER[2];
			 mensaje24[6] = REGISTER[3]; 
			 mensaje24[7]  = 8'd32;  // SPACE 
			 mensaje24[8]  = 8'd124;  // |
			 mensaje24[9]  = 8'd32;  // SPACE 
			 mensaje24[10] = REGISTER[4];
			 mensaje24[11] = REGISTER[5];
			 mensaje24[12] = REGISTER[6];
			 mensaje24[13] = REGISTER[7]; 
			 mensaje24[14]  = 8'd32;  // SPACE 
			 mensaje24[15]  = 8'd124; // |
			 mensaje24[16]  = 8'd32;  // SPACE
			 mensaje24[17]  = 8'd32;  // SPACE
			 mensaje24[18]  = 8'd32;  // SPACE
			 mensaje24[19]  = 8'd32;  // SPACE
			 mensaje24[20]  = 8'd32;  // SPACE
			 mensaje24[21]  = 8'd32;  // SPACE
			 mensaje24[22]  = 8'd32;  // SPACE
			 mensaje24[23] = 8'd32;  // SPACE
			 mensaje24[24] = 8'd32;  //	SPACE
			 mensaje24[25] = 8'd32;  // SPACE
			 mensaje24[26]  = 8'd32;  // SPACE
			 mensaje24[27]  = 8'd32;  // SPACE
			 mensaje24[28]  = 8'd32;  // SPACE
			 mensaje24[29]  = 8'd32;  // SPACE
			 mensaje24[30]  = 8'd32;  // SPACE
			 mensaje24[31]  = 8'd32;  // SPACE
			 mensaje24[32]  = 8'd32;  // SPACE
			 mensaje24[33]  = 8'd32;  // SPACE
			 mensaje24[34]  = 8'd32;  // SPACE
			 mensaje24[35]  = 8'd32;  // SPACE
			 mensaje24[36] = 8'd32;  // SPACE
			 mensaje24[37] = 8'd32;  // SPACE
			 mensaje24[38] = 8'd32;  // SPACE
			 mensaje24[39]  = 8'd32;  // SPACE
			 mensaje24[40]  = 8'd32;  // SPACE
			 mensaje24[41]  = 8'd32;  // SPACE
			 mensaje24[42]  = 8'd32;  // SPACE
			 mensaje24[43]  = 8'd32;  // SPACE
			 mensaje24[44]  = 8'd32;  // SPACE
			 mensaje24[45]  = 8'd32;  // SPACE
			 mensaje24[46]  = 8'd32;  // SPACE
			 mensaje24[47]  = 8'd32;  // SPACE
			 mensaje24[48]  = 8'd32;  // SPACE
			 mensaje24[49] = 8'd32;  // SPACE
			 mensaje24[50] = 8'd32;  // SPACE
			 mensaje24[51] = 8'd124;  // |
			 mensaje24[52] = MEMORYB[0];
			 mensaje24[53] = MEMORYB[1];
			 mensaje24[54] = MEMORYB[2];
			 mensaje24[55] = MEMORYB[3];
			 mensaje24[56] = MEMORYB[4];
			 mensaje24[57] = MEMORYB[5];
			 mensaje24[58] = MEMORYB[6];
			 mensaje24[59] = MEMORYB[7]; 
			 mensaje24[60]  = 8'd32;  // SPACE
			 mensaje24[61]  = 8'd124;  // |
			 mensaje24[62] = MEMORYH[0];
			 mensaje24[63] = MEMORYH[1];
			 mensaje24[64] = 8'd124;  // |
			 mensaje24[65]  = 8'd32;  // SPACE
			 mensaje24[66]  = 8'd32;  // SPACE
			 mensaje24[67]  = 8'd32;  // SPACE
			 mensaje24[68]  = 8'd32;  // SPACE
			 mensaje24[69]  = 8'd32;  // SPACE
			 mensaje24[70]  = 8'd124;  // |
			 mensaje24[71]  = 8'd32;  // SPACE
			 mensaje24[72]  = 8'd32;  // SPACE
			 mensaje24[73] = INSTRUCTIONMEM[0];
			 mensaje24[74] = INSTRUCTIONMEM[1];
			 mensaje24[75] = INSTRUCTIONMEM[2];
			 mensaje24[76] = INSTRUCTIONMEM[3]; 
			 mensaje24[77] = 8'd32;  // SPACE
			 mensaje24[78]  = 8'd124;  // |
			 mensaje24[79]  = 8'd32;  // SPACE
			 mensaje24[80] = INSTRUCTIONMEM[4];
			 mensaje24[81] = INSTRUCTIONMEM[5];
			 mensaje24[82] = INSTRUCTIONMEM[6];
			 mensaje24[83] = INSTRUCTIONMEM[7]; 
			 mensaje24[84]  = 8'd32;  // SPACE
			 mensaje24[85]  = 8'd32;  // SPACE
			 mensaje24[86]  = 8'd124;  // |
			 mensaje24[87]  = 8'd32;  // SPACE
			 
			 mensaje25[0]  = 8'd32;  // SPACE
			 mensaje25[1]  = 8'd124; // |
			 mensaje25[2]  = 8'd32;  // SPACE 
			 mensaje25[3] = REGISTER[0];
			 mensaje25[4] = REGISTER[1];
			 mensaje25[5] = REGISTER[2];
			 mensaje25[6] = REGISTER[3]; 
			 mensaje25[7]  = 8'd32;  // SPACE 
			 mensaje25[8]  = 8'd124;  // |
			 mensaje25[9]  = 8'd32;  // SPACE 
			 mensaje25[10] = REGISTER[4];
			 mensaje25[11] = REGISTER[5];
			 mensaje25[12] = REGISTER[6];
			 mensaje25[13] = REGISTER[7]; 
			 mensaje25[14]  = 8'd32;  // SPACE 
			 mensaje25[15]  = 8'd124; // |
			 mensaje25[16]  = 8'd32;  // SPACE
			 mensaje25[17]  = 8'd32;  // SPACE
			 mensaje25[18]  = 8'd32;  // SPACE
			 mensaje25[19]  = 8'd66;  // B
			 mensaje25[20]  = 8'd82;  // R
			 mensaje25[21]  = 8'd79;  // O
			 mensaje25[22]  = 8'd80;  // P
			 mensaje25[23] = 8'd61;  // =
			 mensaje25[24] = BROP[0];
			 mensaje25[25] = BROP[1];
			 mensaje25[26] = BROP[2];
			 mensaje25[27] = BROP[3];
			 mensaje25[28] = BROP[4]; 
			 mensaje25[29]  = 8'd32;  // SPACE
			 mensaje25[30]  = 8'd32;  // SPACE
			 mensaje25[31]  = 8'd32;  // SPACE
			 mensaje25[32]  = 8'd32;  // SPACE
			 mensaje25[33]  = 8'd32;  // SPACE
			 mensaje25[34]  = 8'd32;  // SPACE
			 mensaje25[35]  = 8'd32;  // SPACE
			 mensaje25[36] = 8'd32;  // SPACE
			 mensaje25[37] = 8'd32;  // SPACE
			 mensaje25[38] = 8'd32;  // SPACE
			 mensaje25[39]  = 8'd32;  // SPACE
			 mensaje25[40]  = 8'd32;  // SPACE
			 mensaje25[41]  = 8'd32;  // SPACE
			 mensaje25[42]  = 8'd32;  // SPACE
			 mensaje25[43]  = 8'd32;  // SPACE
			 mensaje25[44]  = 8'd32;  // SPACE
			 mensaje25[45]  = 8'd32;  // SPACE
			 mensaje25[46]  = 8'd32;  // SPACE
			 mensaje25[47]  = 8'd32;  // SPACE
			 mensaje25[48]  = 8'd32;  // SPACE
			 mensaje25[49] = 8'd32;  // SPACE
			 mensaje25[50] = 8'd32;  // SPACE
			 mensaje25[51] = 8'd124;  // |
			 mensaje25[52] = MEMORYB[0];
			 mensaje25[53] = MEMORYB[1];
			 mensaje25[54] = MEMORYB[2];
			 mensaje25[55] = MEMORYB[3];
			 mensaje25[56] = MEMORYB[4];
			 mensaje25[57] = MEMORYB[5];
			 mensaje25[58] = MEMORYB[6];
			 mensaje25[59] = MEMORYB[7]; 
			 mensaje25[60]  = 8'd32;  // SPACE
			 mensaje25[61]  = 8'd124;  // |
			 mensaje25[62] = MEMORYH[0];
			 mensaje25[63] = MEMORYH[1]; 
			 mensaje25[64] = 8'd124;  // |
			 mensaje25[65]  = 8'd32;  // SPACE
			 mensaje25[66]  = 8'd32;  // SPACE
			 mensaje25[67]  = 8'd32;  // SPACE
			 mensaje25[68]  = 8'd32;  // SPACE
			 mensaje25[69]  = 8'd32;  // SPACE
			 mensaje25[70]  = 8'd124;  // |
			 mensaje25[71]  = 8'd32;  // SPACE
			 mensaje25[72]  = 8'd32;  // SPACE
			 mensaje25[73] = INSTRUCTIONMEM[0];
			 mensaje25[74] = INSTRUCTIONMEM[1];
			 mensaje25[75] = INSTRUCTIONMEM[2];
			 mensaje25[76] = INSTRUCTIONMEM[3]; 
			 mensaje25[77] = 8'd32;  // SPACE
			 mensaje25[78]  = 8'd124;  // |
			 mensaje25[79]  = 8'd32;  // SPACE
			 mensaje25[80] = INSTRUCTIONMEM[4];
			 mensaje25[81] = INSTRUCTIONMEM[5];
			 mensaje25[82] = INSTRUCTIONMEM[6];
			 mensaje25[83] = INSTRUCTIONMEM[7]; 
			 mensaje25[84]  = 8'd32;  // SPACE
			 mensaje25[85]  = 8'd32;  // SPACE
			 mensaje25[86]  = 8'd124;  // |
			 mensaje25[87]  = 8'd32;  // SPACE
			 
			 mensaje26[0]  = 8'd32;  // SPACE
			 mensaje26[1]  = 8'd124; // |
			 mensaje26[2]  = 8'd32;  // SPACE 
			 mensaje26[3] = REGISTER[0];
			 mensaje26[4] = REGISTER[1];
			 mensaje26[5] = REGISTER[2];
			 mensaje26[6] = REGISTER[3]; 
			 mensaje26[7]  = 8'd32;  // SPACE 
			 mensaje26[8]  = 8'd124;  // |
			 mensaje26[9]  = 8'd32;  // SPACE 
			 mensaje26[10] = REGISTER[4];
			 mensaje26[11] = REGISTER[5];
			 mensaje26[12] = REGISTER[6];
			 mensaje26[13] = REGISTER[7]; 
			 mensaje26[14]  = 8'd32;  // SPACE 
			 mensaje26[15]  = 8'd124; // |
			 mensaje26[16]  = 8'd32;  // SPACE
			 mensaje26[17]  = 8'd32;  // SPACE
			 mensaje26[18]  = 8'd32;  // SPACE
			 mensaje26[19]  = 8'd32;  // SPACE
			 mensaje26[20]  = 8'd32;  // SPACE
			 mensaje26[21]  = 8'd32;  // SPACE
			 mensaje26[22]  = 8'd32;  // SPACE
			 mensaje26[23] = 8'd32;  // SPACE
			 mensaje26[24] = 8'd32;  //	SPACE
			 mensaje26[25] = 8'd32;  // SPACE
			 mensaje26[26]  = 8'd32;  // SPACE
			 mensaje26[27]  = 8'd32;  // SPACE
			 mensaje26[28]  = 8'd32;  // SPACE
			 mensaje26[29]  = 8'd32;  // SPACE
			 mensaje26[30]  = 8'd32;  // SPACE
			 mensaje26[31]  = 8'd32;  // SPACE
			 mensaje26[32]  = 8'd32;  // SPACE
			 mensaje26[33]  = 8'd32;  // SPACE
			 mensaje26[34]  = 8'd32;  // SPACE
			 mensaje26[35]  = 8'd32;  // SPACE
			 mensaje26[36] = 8'd32;  // SPACE
			 mensaje26[37] = 8'd32;  // SPACE
			 mensaje26[38] = 8'd32;  // SPACE
			 mensaje26[39]  = 8'd32;  // SPACE
			 mensaje26[40]  = 8'd32;  // SPACE
			 mensaje26[41]  = 8'd32;  // SPACE
			 mensaje26[42]  = 8'd32;  // SPACE
			 mensaje26[43]  = 8'd32;  // SPACE
			 mensaje26[44]  = 8'd32;  // SPACE
			 mensaje26[45]  = 8'd32;  // SPACE
			 mensaje26[46]  = 8'd32;  // SPACE
			 mensaje26[47]  = 8'd32;  // SPACE
			 mensaje26[48]  = 8'd32;  // SPACE
			 mensaje26[49] = 8'd32;  // SPACE
			 mensaje26[50] = 8'd32;  // SPACE
			 mensaje26[51] = 8'd124;  // |
			 mensaje26[52] = MEMORYB[0];
			 mensaje26[53] = MEMORYB[1];
			 mensaje26[54] = MEMORYB[2];
			 mensaje26[55] = MEMORYB[3];
			 mensaje26[56] = MEMORYB[4];
			 mensaje26[57] = MEMORYB[5];
			 mensaje26[58] = MEMORYB[6];
			 mensaje26[59] = MEMORYB[7]; 
			 mensaje26[60]  = 8'd32;  // SPACE
			 mensaje26[61]  = 8'd124;  // |
			 mensaje26[62] = MEMORYH[0];
			 mensaje26[63] = MEMORYH[1];
			 mensaje26[64] = 8'd124;  // |
			 mensaje26[65]  = 8'd32;  // SPACE
			 mensaje26[66]  = 8'd32;  // SPACE
			 mensaje26[67]  = 8'd32;  // SPACE
			 mensaje26[68]  = 8'd32;  // SPACE
			 mensaje26[69]  = 8'd32;  // SPACE
			 mensaje26[70]  = 8'd124;  // |
			 mensaje26[71]  = 8'd32;  // SPACE
			 mensaje26[72]  = 8'd32;  // SPACE
			 mensaje26[73] = INSTRUCTIONMEM[0];
			 mensaje26[74] = INSTRUCTIONMEM[1];
			 mensaje26[75] = INSTRUCTIONMEM[2];
			 mensaje26[76] = INSTRUCTIONMEM[3]; 
			 mensaje26[77] = 8'd32;  // SPACE
			 mensaje26[78]  = 8'd124;  // |
			 mensaje26[79]  = 8'd32;  // SPACE
			 mensaje26[80] = INSTRUCTIONMEM[4];
			 mensaje26[81] = INSTRUCTIONMEM[5];
			 mensaje26[82] = INSTRUCTIONMEM[6];
			 mensaje26[83] = INSTRUCTIONMEM[7]; 
			 mensaje26[84]  = 8'd32;  // SPACE
			 mensaje26[85]  = 8'd32;  // SPACE
			 mensaje26[86]  = 8'd124;  // |
			 mensaje26[87]  = 8'd32;  // SPACE
			 
			 mensaje27[0]  = 8'd32;  // SPACE
			 mensaje27[1]  = 8'd124; // |
			 mensaje27[2]  = 8'd32;  // SPACE 
			 mensaje27[3] = REGISTER[0];
			 mensaje27[4] = REGISTER[1];
			 mensaje27[5] = REGISTER[2];
			 mensaje27[6] = REGISTER[3]; 
			 mensaje27[7]  = 8'd32;  // SPACE 
			 mensaje27[8]  = 8'd124;  // |
			 mensaje27[9]  = 8'd32;  // SPACE 
			 mensaje27[10] = REGISTER[4];
			 mensaje27[11] = REGISTER[5];
			 mensaje27[12] = REGISTER[6];
			 mensaje27[13] = REGISTER[7]; 
			 mensaje27[14]  = 8'd32;  // SPACE 
			 mensaje27[15]  = 8'd124; // |
			 mensaje27[16]  = 8'd32;  // SPACE
			 mensaje27[17]  = 8'd32;  // SPACE
			 mensaje27[18]  = 8'd32;  // SPACE
			 mensaje27[19]  = 8'd66;  // B
			 mensaje27[20]  = 8'd82;  // R
			 mensaje27[21]  = 8'd79;  // O
			 mensaje27[22]  = 8'd85;  // U
			 mensaje27[23] = 8'd84;  // T
			 mensaje27[24] = 8'd61;  // =
			 mensaje27[25] = BUOUT; 
			 mensaje27[26]  = 8'd32;  // SPACE
			 mensaje27[27]  = 8'd32;  // SPACE
			 mensaje27[28]  = 8'd32;  // SPACE
			 mensaje27[29]  = 8'd32;  // SPACE
			 mensaje27[30]  = 8'd32;  // SPACE
			 mensaje27[31]  = 8'd32;  // SPACE
			 mensaje27[32]  = 8'd32;  // SPACE
			 mensaje27[33]  = 8'd32;  // SPACE
			 mensaje27[34]  = 8'd32;  // SPACE
			 mensaje27[35]  = 8'd32;  // SPACE
			 mensaje27[36] = 8'd32;  // SPACE
			 mensaje27[37] = 8'd32;  // SPACE
			 mensaje27[38] = 8'd32;  // SPACE
			 mensaje27[39]  = 8'd32;  // SPACE
			 mensaje27[40]  = 8'd32;  // SPACE
			 mensaje27[41]  = 8'd32;  // SPACE
			 mensaje27[42]  = 8'd32;  // SPACE
			 mensaje27[43]  = 8'd32;  // SPACE
			 mensaje27[44]  = 8'd32;  // SPACE
			 mensaje27[45]  = 8'd32;  // SPACE
			 mensaje27[46]  = 8'd32;  // SPACE
			 mensaje27[47]  = 8'd32;  // SPACE
			 mensaje27[48]  = 8'd32;  // SPACE
			 mensaje27[49] = 8'd32;  // SPACE
			 mensaje27[50] = 8'd32;  // SPACE
			 mensaje27[51] = 8'd124;  // |
			 mensaje27[52] = MEMORYB[0];
			 mensaje27[53] = MEMORYB[1];
			 mensaje27[54] = MEMORYB[2];
			 mensaje27[55] = MEMORYB[3];
			 mensaje27[56] = MEMORYB[4];
			 mensaje27[57] = MEMORYB[5];
			 mensaje27[58] = MEMORYB[6];
			 mensaje27[59] = MEMORYB[7]; 
			 mensaje27[60]  = 8'd32;  // SPACE
			 mensaje27[61]  = 8'd124;  // |
			 mensaje27[62] = MEMORYH[0];
			 mensaje27[63] = MEMORYH[1]; 
			 mensaje27[64] = 8'd124;  // |
			 mensaje27[65]  = 8'd32;  // SPACE
			 mensaje27[66]  = 8'd32;  // SPACE
			 mensaje27[67]  = 8'd32;  // SPACE
			 mensaje27[68]  = 8'd32;  // SPACE
			 mensaje27[69]  = 8'd32;  // SPACE
			 mensaje27[70]  = 8'd124;  // |
			 mensaje27[71]  = 8'd32;  // SPACE
			 mensaje27[72]  = 8'd32;  // SPACE
			 mensaje27[73] = INSTRUCTIONMEM[0];
			 mensaje27[74] = INSTRUCTIONMEM[1];
			 mensaje27[75] = INSTRUCTIONMEM[2];
			 mensaje27[76] = INSTRUCTIONMEM[3];
			 mensaje27[77] = 8'd32;  // SPACE
			 mensaje27[78]  = 8'd124;  // |
			 mensaje27[79]  = 8'd32;  // SPACE
			 mensaje27[80] = INSTRUCTIONMEM[4];
			 mensaje27[81] = INSTRUCTIONMEM[5];
			 mensaje27[82] = INSTRUCTIONMEM[6];
			 mensaje27[83] = INSTRUCTIONMEM[7];  
			 mensaje27[84]  = 8'd32;  // SPACE
			 mensaje27[85]  = 8'd32;  // SPACE
			 mensaje27[86]  = 8'd124;  // |
			 mensaje27[87]  = 8'd32;  // SPACE
			 
			 mensaje28[0]  = 8'd32;  // SPACE
			 mensaje28[1]  = 8'd124; // |
			 mensaje28[2]  = 8'd32;  // SPACE 
			 mensaje28[3] = REGISTER[0];
			 mensaje28[4] = REGISTER[1];
			 mensaje28[5] = REGISTER[2];
			 mensaje28[6] = REGISTER[3]; 
			 mensaje28[7]  = 8'd32;  // SPACE 
			 mensaje28[8]  = 8'd124;  // |
			 mensaje28[9]  = 8'd32;  // SPACE 
			 mensaje28[10] = REGISTER[4];
			 mensaje28[11] = REGISTER[5];
			 mensaje28[12] = REGISTER[6];
			 mensaje28[13] = REGISTER[7]; 
			 mensaje28[14]  = 8'd32;  // SPACE 
			 mensaje28[15]  = 8'd124; // |
			 mensaje28[16]  = 8'd32;  // SPACE
			 mensaje28[17]  = 8'd32;  // SPACE
			 mensaje28[18]  = 8'd32;  // SPACE
			 mensaje28[19]  = 8'd32;  // SPACE
			 mensaje28[20]  = 8'd32;  // SPACE
			 mensaje28[21]  = 8'd32;  // SPACE
			 mensaje28[22]  = 8'd32;  // SPACE
			 mensaje28[23] = 8'd32;  // SPACE
			 mensaje28[24] = 8'd32;  //	SPACE
			 mensaje28[25] = 8'd32;  // SPACE
			 mensaje28[26]  = 8'd32;  // SPACE
			 mensaje28[27]  = 8'd32;  // SPACE
			 mensaje28[28]  = 8'd32;  // SPACE
			 mensaje28[29]  = 8'd32;  // SPACE
			 mensaje28[30]  = 8'd32;  // SPACE
			 mensaje28[31]  = 8'd32;  // SPACE
			 mensaje28[32]  = 8'd32;  // SPACE
			 mensaje28[33]  = 8'd32;  // SPACE
			 mensaje28[34]  = 8'd32;  // SPACE
			 mensaje28[35]  = 8'd32;  // SPACE
			 mensaje28[36] = 8'd32;  // SPACE
			 mensaje28[37] = 8'd32;  // SPACE
			 mensaje28[38] = 8'd32;  // SPACE
			 mensaje28[39]  = 8'd32;  // SPACE
			 mensaje28[40]  = 8'd32;  // SPACE
			 mensaje28[41]  = 8'd32;  // SPACE
			 mensaje28[42]  = 8'd32;  // SPACE
			 mensaje28[43]  = 8'd32;  // SPACE
			 mensaje28[44]  = 8'd32;  // SPACE
			 mensaje28[45]  = 8'd32;  // SPACE
			 mensaje28[46]  = 8'd32;  // SPACE
			 mensaje28[47]  = 8'd32;  // SPACE
			 mensaje28[48]  = 8'd32;  // SPACE
			 mensaje28[49] = 8'd32;  // SPACE
			 mensaje28[50] = 8'd32;  // SPACE
			 mensaje28[51] = 8'd124;  // |
			 mensaje28[52] = MEMORYB[0];
			 mensaje28[53] = MEMORYB[1];
			 mensaje28[54] = MEMORYB[2];
			 mensaje28[55] = MEMORYB[3];
			 mensaje28[56] = MEMORYB[4];
			 mensaje28[57] = MEMORYB[5];
			 mensaje28[58] = MEMORYB[6];
			 mensaje28[59] = MEMORYB[7]; 
			 mensaje28[60]  = 8'd32;  // SPACE
			 mensaje28[61]  = 8'd124;  // |
			 mensaje28[62] = MEMORYH[0];
			 mensaje28[63] = MEMORYH[1];
			 mensaje28[64] = 8'd124;  // |
			 mensaje28[65]  = 8'd32;  // SPACE
			 mensaje28[66]  = 8'd32;  // SPACE
			 mensaje28[67]  = 8'd32;  // SPACE
			 mensaje28[68]  = 8'd32;  // SPACE
			 mensaje28[69]  = 8'd32;  // SPACE
			 mensaje28[70]  = 8'd124;  // |
			 mensaje28[71]  = 8'd32;  // SPACE
			 mensaje28[72]  = 8'd32;  // SPACE
			 mensaje28[73] = INSTRUCTIONMEM[0];
			 mensaje28[74] = INSTRUCTIONMEM[1];
			 mensaje28[75] = INSTRUCTIONMEM[2];
			 mensaje28[76] = INSTRUCTIONMEM[3]; 
			 mensaje28[77] = 8'd32;  // SPACE
			 mensaje28[78]  = 8'd124;  // |
			 mensaje28[79]  = 8'd32;  // SPACE
			 mensaje28[80] = INSTRUCTIONMEM[4];
			 mensaje28[81] = INSTRUCTIONMEM[5];
			 mensaje28[82] = INSTRUCTIONMEM[6];
			 mensaje28[83] = INSTRUCTIONMEM[7]; 
			 mensaje28[84]  = 8'd32;  // SPACE
			 mensaje28[85]  = 8'd32;  // SPACE
			 mensaje28[86]  = 8'd124;  // |
			 mensaje28[87]  = 8'd32;  // SPACE
			 
			 mensaje29[0]  = 8'd32;  // SPACE
			 mensaje29[1]  = 8'd124; // |
			 mensaje29[2]  = 8'd32;  // SPACE 
			 mensaje29[3] = REGISTER[0];
			 mensaje29[4] = REGISTER[1];
			 mensaje29[5] = REGISTER[2];
			 mensaje29[6] = REGISTER[3]; 
			 mensaje29[7]  = 8'd32;  // SPACE 
			 mensaje29[8]  = 8'd124;  // |
			 mensaje29[9]  = 8'd32;  // SPACE 
			 mensaje29[10] = REGISTER[4];
			 mensaje29[11] = REGISTER[5];
			 mensaje29[12] = REGISTER[6];
			 mensaje29[13] = REGISTER[7]; 
			 mensaje29[14]  = 8'd32;  // SPACE 
			 mensaje29[15]  = 8'd124; // |
			 mensaje29[16]  = 8'd32;  // SPACE
			 mensaje29[17]  = 8'd32;  // SPACE
			 mensaje29[18]  = 8'd32;  // SPACE
			 mensaje29[19]  = 8'd32;  // SPACE
			 mensaje29[20]  = 8'd32;  // SPACE
			 mensaje29[21]  = 8'd32;  // SPACE
			 mensaje29[22]  = 8'd32;  // SPACE
			 mensaje29[23] = 8'd32;  // SPACE
			 mensaje29[24] = 8'd32;  //	SPACE
			 mensaje29[25] = 8'd32;  // SPACE
			 mensaje29[26]  = 8'd32;  // SPACE
			 mensaje29[27]  = 8'd32;  // SPACE
			 mensaje29[28]  = 8'd32;  // SPACE
			 mensaje29[29]  = 8'd32;  // SPACE
			 mensaje29[30]  = 8'd32;  // SPACE
			 mensaje29[31]  = 8'd32;  // SPACE
			 mensaje29[32]  = 8'd32;  // SPACE
			 mensaje29[33]  = 8'd32;  // SPACE
			 mensaje29[34]  = 8'd32;  // SPACE
			 mensaje29[35]  = 8'd32;  // SPACE
			 mensaje29[36] = 8'd32;  // SPACE
			 mensaje29[37] = 8'd32;  // SPACE
			 mensaje29[38] = 8'd32;  // SPACE
			 mensaje29[39]  = 8'd32;  // SPACE
			 mensaje29[40]  = 8'd32;  // SPACE
			 mensaje29[41]  = 8'd32;  // SPACE
			 mensaje29[42]  = 8'd32;  // SPACE
			 mensaje29[43]  = 8'd32;  // SPACE
			 mensaje29[44]  = 8'd32;  // SPACE
			 mensaje29[45]  = 8'd32;  // SPACE
			 mensaje29[46]  = 8'd32;  // SPACE
			 mensaje29[47]  = 8'd32;  // SPACE
			 mensaje29[48]  = 8'd32;  // SPACE
			 mensaje29[49] = 8'd32;  // SPACE
			 mensaje29[50] = 8'd32;  // SPACE
			 mensaje29[51] = 8'd124;  // |
			 mensaje29[52] = MEMORYB[0];
			 mensaje29[53] = MEMORYB[1];
			 mensaje29[54] = MEMORYB[2];
			 mensaje29[55] = MEMORYB[3];
			 mensaje29[56] = MEMORYB[4];
			 mensaje29[57] = MEMORYB[5];
			 mensaje29[58] = MEMORYB[6];
			 mensaje29[59] = MEMORYB[7]; 
			 mensaje29[60]  = 8'd32;  // SPACE
			 mensaje29[61]  = 8'd124;  // |
			 mensaje29[62] = MEMORYH[0];
			 mensaje29[63] = MEMORYH[1];
			 mensaje29[64] = 8'd124;  // |
			 mensaje29[65]  = 8'd32;  // SPACE
			 mensaje29[66]  = 8'd32;  // SPACE
			 mensaje29[67]  = 8'd32;  // SPACE
			 mensaje29[68]  = 8'd32;  // SPACE
			 mensaje29[69]  = 8'd32;  // SPACE
			 mensaje29[70]  = 8'd124;  // |
			 mensaje29[71]  = 8'd32;  // SPACE
			 mensaje29[72]  = 8'd32;  // SPACE
			 mensaje29[73] = INSTRUCTIONMEM[0];
			 mensaje29[74] = INSTRUCTIONMEM[1];
			 mensaje29[75] = INSTRUCTIONMEM[2];
			 mensaje29[76] = INSTRUCTIONMEM[3]; 
			 mensaje29[77] = 8'd32;  // SPACE
			 mensaje29[78]  = 8'd124;  // |
			 mensaje29[79]  = 8'd32;  // SPACE
			 mensaje29[80] = INSTRUCTIONMEM[4];
			 mensaje29[81] = INSTRUCTIONMEM[5];
			 mensaje29[82] = INSTRUCTIONMEM[6];
			 mensaje29[83] = INSTRUCTIONMEM[7]; 
			 mensaje29[84]  = 8'd32;  // SPACE
			 mensaje29[85]  = 8'd32;  // SPACE
			 mensaje29[86]  = 8'd124;  // |
			 mensaje29[87]  = 8'd32;  // SPACE
			 
			 mensaje30[0]  = 8'd32;  // SPACE
			 mensaje30[1]  = 8'd124; // |
			 mensaje30[2]  = 8'd32;  // SPACE 
			 mensaje30[3] = REGISTER[0];
			 mensaje30[4] = REGISTER[1];
			 mensaje30[5] = REGISTER[2];
			 mensaje30[6] = REGISTER[3]; 
			 mensaje30[7]  = 8'd32;  // SPACE 
			 mensaje30[8]  = 8'd124;  // |
			 mensaje30[9]  = 8'd32;  // SPACE 
			 mensaje30[10] = REGISTER[4];
			 mensaje30[11] = REGISTER[5];
			 mensaje30[12] = REGISTER[6];
			 mensaje30[13] = REGISTER[7]; 
			 mensaje30[14]  = 8'd32;  // SPACE 
			 mensaje30[15]  = 8'd124; // |
			 mensaje30[16]  = 8'd32;  // SPACE
			 mensaje30[17]  = 8'd32;  // SPACE
			 mensaje30[18]  = 8'd32;  // SPACE
			 mensaje30[19]  = 8'd32;  // SPACE
			 mensaje30[20]  = 8'd32;  // SPACE
			 mensaje30[21]  = 8'd32;  // SPACE
			 mensaje30[22]  = 8'd32;  // SPACE
			 mensaje30[23] = 8'd32;  // SPACE
			 mensaje30[24] = 8'd32;  //	SPACE
			 mensaje30[25] = 8'd32;  // SPACE
			 mensaje30[26]  = 8'd32;  // SPACE
			 mensaje30[27]  = 8'd32;  // SPACE
			 mensaje30[28]  = 8'd32;  // SPACE
			 mensaje30[29]  = 8'd32;  // SPACE
			 mensaje30[30]  = 8'd32;  // SPACE
			 mensaje30[31]  = 8'd32;  // SPACE
			 mensaje30[32]  = 8'd32;  // SPACE
			 mensaje30[33]  = 8'd32;  // SPACE
			 mensaje30[34]  = 8'd32;  // SPACE
			 mensaje30[35]  = 8'd32;  // SPACE
			 mensaje30[36] = 8'd32;  // SPACE
			 mensaje30[37] = 8'd32;  // SPACE
			 mensaje30[38] = 8'd32;  // SPACE
			 mensaje30[39]  = 8'd32;  // SPACE
			 mensaje30[40]  = 8'd32;  // SPACE
			 mensaje30[41]  = 8'd32;  // SPACE
			 mensaje30[42]  = 8'd32;  // SPACE
			 mensaje30[43]  = 8'd32;  // SPACE
			 mensaje30[44]  = 8'd32;  // SPACE
			 mensaje30[45]  = 8'd32;  // SPACE
			 mensaje30[46]  = 8'd32;  // SPACE
			 mensaje30[47]  = 8'd32;  // SPACE
			 mensaje30[48]  = 8'd32;  // SPACE
			 mensaje30[49] = 8'd32;  // SPACE
			 mensaje30[50] = 8'd32;  // SPACE
			 mensaje30[51] = 8'd124;  // |
			 mensaje30[52] = MEMORYB[0];
			 mensaje30[53] = MEMORYB[1];
			 mensaje30[54] = MEMORYB[2];
			 mensaje30[55] = MEMORYB[3];
			 mensaje30[56] = MEMORYB[4];
			 mensaje30[57] = MEMORYB[5];
			 mensaje30[58] = MEMORYB[6];
			 mensaje30[59] = MEMORYB[7]; 
			 mensaje30[60]  = 8'd32;  // SPACE
			 mensaje30[61]  = 8'd124;  // |
			 mensaje30[62] = MEMORYH[0];
			 mensaje30[63] = MEMORYH[1];
			 mensaje30[64] = 8'd124;  // |
			 mensaje30[65]  = 8'd32;  // SPACE
			 mensaje30[66]  = 8'd32;  // SPACE
			 mensaje30[67]  = 8'd32;  // SPACE
			 mensaje30[68]  = 8'd32;  // SPACE
			 mensaje30[69]  = 8'd32;  // SPACE
			 mensaje30[70]  = 8'd124;  // |
			 mensaje30[71]  = 8'd32;  // SPACE
			 mensaje30[72]  = 8'd32;  // SPACE
			 mensaje30[73] = INSTRUCTIONMEM[0];
			 mensaje30[74] = INSTRUCTIONMEM[1];
			 mensaje30[75] = INSTRUCTIONMEM[2];
			 mensaje30[76] = INSTRUCTIONMEM[3]; 
			 mensaje30[77] = 8'd32;  // SPACE
			 mensaje30[78]  = 8'd124;  // |
			 mensaje30[79]  = 8'd32;  // SPACE
			 mensaje30[80] = INSTRUCTIONMEM[4];
			 mensaje30[81] = INSTRUCTIONMEM[5];
			 mensaje30[82] = INSTRUCTIONMEM[6];
			 mensaje30[83] = INSTRUCTIONMEM[7]; 
			 mensaje30[84]  = 8'd32;  // SPACE
			 mensaje30[85]  = 8'd32;  // SPACE
			 mensaje30[86]  = 8'd124;  // |
			 mensaje30[87]  = 8'd32;  // SPACE
			 
			 mensaje31[0]  = 8'd32;  // SPACE
			 mensaje31[1]  = 8'd124; // |
			 mensaje31[2]  = 8'd32;  // SPACE 
			 mensaje31[3] = REGISTER[0];
			 mensaje31[4] = REGISTER[1];
			 mensaje31[5] = REGISTER[2];
			 mensaje31[6] = REGISTER[3]; 
			 mensaje31[7]  = 8'd32;  // SPACE 
			 mensaje31[8]  = 8'd124;  // |
			 mensaje31[9]  = 8'd32;  // SPACE 
			 mensaje31[10] = REGISTER[4];
			 mensaje31[11] = REGISTER[5];
			 mensaje31[12] = REGISTER[6];
			 mensaje31[13] = REGISTER[7]; 
			 mensaje31[14]  = 8'd32;  // SPACE 
			 mensaje31[15]  = 8'd124; // |
			 mensaje31[16]  = 8'd32;  // SPACE
			 mensaje31[17]  = 8'd32;  // SPACE
			 mensaje31[18]  = 8'd32;  // SPACE
			 mensaje31[19]  = 8'd32;  // SPACE
			 mensaje31[20]  = 8'd32;  // SPACE
			 mensaje31[21]  = 8'd32;  // SPACE
			 mensaje31[22]  = 8'd32;  // SPACE
			 mensaje31[23] = 8'd32;  // SPACE
			 mensaje31[24] = 8'd32;  //	SPACE
			 mensaje31[25] = 8'd32;  // SPACE
			 mensaje31[26]  = 8'd32;  // SPACE
			 mensaje31[27]  = 8'd32;  // SPACE
			 mensaje31[28]  = 8'd32;  // SPACE
			 mensaje31[29]  = 8'd32;  // SPACE
			 mensaje31[30]  = 8'd32;  // SPACE
			 mensaje31[31]  = 8'd32;  // SPACE
			 mensaje31[32]  = 8'd32;  // SPACE
			 mensaje31[33]  = 8'd32;  // SPACE
			 mensaje31[34]  = 8'd32;  // SPACE
			 mensaje31[35]  = 8'd32;  // SPACE
			 mensaje31[36] = 8'd32;  // SPACE
			 mensaje31[37] = 8'd32;  // SPACE
			 mensaje31[38] = 8'd32;  // SPACE
			 mensaje31[39]  = 8'd32;  // SPACE
			 mensaje31[40]  = 8'd32;  // SPACE
			 mensaje31[41]  = 8'd32;  // SPACE
			 mensaje31[42]  = 8'd32;  // SPACE
			 mensaje31[43]  = 8'd32;  // SPACE
			 mensaje31[44]  = 8'd32;  // SPACE
			 mensaje31[45]  = 8'd32;  // SPACE
			 mensaje31[46]  = 8'd32;  // SPACE
			 mensaje31[47]  = 8'd32;  // SPACE
			 mensaje31[48]  = 8'd32;  // SPACE
			 mensaje31[49] = 8'd32;  // SPACE
			 mensaje31[50] = 8'd32;  // SPACE
			 mensaje31[51] = 8'd124;  // |
			 mensaje31[52] = MEMORYB[0];
			 mensaje31[53] = MEMORYB[1];
			 mensaje31[54] = MEMORYB[2];
			 mensaje31[55] = MEMORYB[3];
			 mensaje31[56] = MEMORYB[4];
			 mensaje31[57] = MEMORYB[5];
			 mensaje31[58] = MEMORYB[6];
			 mensaje31[59] = MEMORYB[7]; 
			 mensaje31[60]  = 8'd32;  // SPACE
			 mensaje31[61]  = 8'd124;  // |
			 mensaje31[62] = MEMORYH[0];
			 mensaje31[63] = MEMORYH[1];
			 mensaje31[64] = 8'd124;  // |
			 mensaje31[65]  = 8'd32;  // SPACE
			 mensaje31[66]  = 8'd32;  // SPACE
			 mensaje31[67]  = 8'd32;  // SPACE
			 mensaje31[68]  = 8'd32;  // SPACE
			 mensaje31[69]  = 8'd32;  // SPACE
			 mensaje31[70]  = 8'd124;  // |
			 mensaje31[71]  = 8'd32;  // SPACE
			 mensaje31[72]  = 8'd32;  // SPACE
			 mensaje31[73] = INSTRUCTIONMEM[0];
			 mensaje31[74] = INSTRUCTIONMEM[1];
			 mensaje31[75] = INSTRUCTIONMEM[2];
			 mensaje31[76] = INSTRUCTIONMEM[3]; 
			 mensaje31[77] = 8'd32;  // SPACE
			 mensaje31[78]  = 8'd124;  // |
			 mensaje31[79]  = 8'd32;  // SPACE
			 mensaje31[80] = INSTRUCTIONMEM[4];
			 mensaje31[81] = INSTRUCTIONMEM[5];
			 mensaje31[82] = INSTRUCTIONMEM[6];
			 mensaje31[83] = INSTRUCTIONMEM[7]; 
			 mensaje31[84]  = 8'd32;  // SPACE
			 mensaje31[85]  = 8'd32;  // SPACE
			 mensaje31[86]  = 8'd124;  // |
			 mensaje31[87]  = 8'd32;  // SPACE
			 
			 mensaje32[0]  = 8'd32;  // SPACE
			 mensaje32[1]  = 8'd124; // |
			 mensaje32[2]  = 8'd32;  // SPACE 
			 mensaje32[3] = REGISTER[0];
			 mensaje32[4] = REGISTER[1];
			 mensaje32[5] = REGISTER[2];
			 mensaje32[6] = REGISTER[3]; 
			 mensaje32[7]  = 8'd32;  // SPACE 
			 mensaje32[8]  = 8'd124;  // |
			 mensaje32[9]  = 8'd32;  // SPACE 
			 mensaje32[10] = REGISTER[4];
			 mensaje32[11] = REGISTER[5];
			 mensaje32[12] = REGISTER[6];
			 mensaje32[13] = REGISTER[7]; 
			 mensaje32[14]  = 8'd32;  // SPACE 
			 mensaje32[15]  = 8'd124; // |
			 mensaje32[16]  = 8'd32;  // SPACE
			 mensaje32[17]  = 8'd32;  // SPACE
			 mensaje32[18]  = 8'd32;  // SPACE
			 mensaje32[19]  = 8'd32;  // SPACE
			 mensaje32[20]  = 8'd32;  // SPACE
			 mensaje32[21]  = 8'd32;  // SPACE
			 mensaje32[22]  = 8'd32;  // SPACE
			 mensaje32[23] = 8'd32;  // SPACE
			 mensaje32[24] = 8'd32;  //	SPACE
			 mensaje32[25] = 8'd32;  // SPACE
			 mensaje32[26]  = 8'd32;  // SPACE
			 mensaje32[27]  = 8'd32;  // SPACE
			 mensaje32[28]  = 8'd32;  // SPACE
			 mensaje32[29]  = 8'd32;  // SPACE
			 mensaje32[30]  = 8'd32;  // SPACE
			 mensaje32[31]  = 8'd32;  // SPACE
			 mensaje32[32]  = 8'd32;  // SPACE
			 mensaje32[33]  = 8'd32;  // SPACE
			 mensaje32[34]  = 8'd32;  // SPACE
			 mensaje32[35]  = 8'd32;  // SPACE
			 mensaje32[36] = 8'd32;  // SPACE
			 mensaje32[37] = 8'd32;  // SPACE
			 mensaje32[38] = 8'd32;  // SPACE
			 mensaje32[39]  = 8'd32;  // SPACE
			 mensaje32[40]  = 8'd32;  // SPACE
			 mensaje32[41]  = 8'd32;  // SPACE
			 mensaje32[42]  = 8'd32;  // SPACE
			 mensaje32[43]  = 8'd32;  // SPACE
			 mensaje32[44]  = 8'd32;  // SPACE
			 mensaje32[45]  = 8'd32;  // SPACE
			 mensaje32[46]  = 8'd32;  // SPACE
			 mensaje32[47]  = 8'd32;  // SPACE
			 mensaje32[48]  = 8'd32;  // SPACE
			 mensaje32[49] = 8'd32;  // SPACE
			 mensaje32[50] = 8'd32;  // SPACE
			 mensaje32[51] = 8'd124;  // |
			 mensaje32[52] = MEMORYB[0];
			 mensaje32[53] = MEMORYB[1];
			 mensaje32[54] = MEMORYB[2];
			 mensaje32[55] = MEMORYB[3];
			 mensaje32[56] = MEMORYB[4];
			 mensaje32[57] = MEMORYB[5];
			 mensaje32[58] = MEMORYB[6];
			 mensaje32[59] = MEMORYB[7]; 
			 mensaje32[60]  = 8'd32;  // SPACE
			 mensaje32[61]  = 8'd124;  // |
			 mensaje32[62] = MEMORYH[0];
			 mensaje32[63] = MEMORYH[1];
			 mensaje32[64] = 8'd124;  // |
			 mensaje32[65]  = 8'd32;  // SPACE
			 mensaje32[66]  = 8'd32;  // SPACE
			 mensaje32[67]  = 8'd32;  // SPACE
			 mensaje32[68]  = 8'd32;  // SPACE
			 mensaje32[69]  = 8'd32;  // SPACE
			 mensaje32[70]  = 8'd124;  // |
			 mensaje32[71]  = 8'd32;  // SPACE
			 mensaje32[72]  = 8'd32;  // SPACE
			 mensaje32[73] = INSTRUCTIONMEM[0];
			 mensaje32[74] = INSTRUCTIONMEM[1];
			 mensaje32[75] = INSTRUCTIONMEM[2];
			 mensaje32[76] = INSTRUCTIONMEM[3]; 
			 mensaje32[77] = 8'd32;  // SPACE
			 mensaje32[78]  = 8'd124;  // |
			 mensaje32[79]  = 8'd32;  // SPACE
			 mensaje32[80] = INSTRUCTIONMEM[4];
			 mensaje32[81] = INSTRUCTIONMEM[5];
			 mensaje32[82] = INSTRUCTIONMEM[6];
			 mensaje32[83] = INSTRUCTIONMEM[7]; 
			 mensaje32[84]  = 8'd32;  // SPACE
			 mensaje32[85]  = 8'd32;  // SPACE
			 mensaje32[86]  = 8'd124;  // |
			 mensaje32[87]  = 8'd32;  // SPACE
			 
			 mensaje33[0]  = 8'd32;  // SPACE
			 mensaje33[1]  = 8'd124; // |
			 mensaje33[2]  = 8'd32;  // SPACE 
			 mensaje33[3] = REGISTER[0];
			 mensaje33[4] = REGISTER[1];
			 mensaje33[5] = REGISTER[2];
			 mensaje33[6] = REGISTER[3]; 
			 mensaje33[7]  = 8'd32;  // SPACE 
			 mensaje33[8]  = 8'd124;  // |
			 mensaje33[9]  = 8'd32;  // SPACE 
			 mensaje33[10] = REGISTER[4];
			 mensaje33[11] = REGISTER[5];
			 mensaje33[12] = REGISTER[6];
			 mensaje33[13] = REGISTER[7]; 
			 mensaje33[14]  = 8'd32;  // SPACE 
			 mensaje33[15]  = 8'd124; // |
			 mensaje33[16]  = 8'd32;  // SPACE
			 mensaje33[17]  = 8'd32;  // SPACE
			 mensaje33[18]  = 8'd32;  // SPACE
			 mensaje33[19]  = 8'd32;  // SPACE
			 mensaje33[20]  = 8'd32;  // SPACE
			 mensaje33[21]  = 8'd32;  // SPACE
			 mensaje33[22]  = 8'd32;  // SPACE
			 mensaje33[23] = 8'd32;  // SPACE
			 mensaje33[24] = 8'd32;  //	SPACE
			 mensaje33[25] = 8'd32;  // SPACE
			 mensaje33[26]  = 8'd32;  // SPACE
			 mensaje33[27]  = 8'd32;  // SPACE
			 mensaje33[28]  = 8'd32;  // SPACE
			 mensaje33[29]  = 8'd32;  // SPACE
			 mensaje33[30]  = 8'd32;  // SPACE
			 mensaje33[31]  = 8'd32;  // SPACE
			 mensaje33[32]  = 8'd32;  // SPACE
			 mensaje33[33]  = 8'd32;  // SPACE
			 mensaje33[34]  = 8'd32;  // SPACE
			 mensaje33[35]  = 8'd32;  // SPACE
			 mensaje33[36] = 8'd32;  // SPACE
			 mensaje33[37] = 8'd32;  // SPACE
			 mensaje33[38] = 8'd32;  // SPACE
			 mensaje33[39]  = 8'd32;  // SPACE
			 mensaje33[40]  = 8'd32;  // SPACE
			 mensaje33[41]  = 8'd32;  // SPACE
			 mensaje33[42]  = 8'd32;  // SPACE
			 mensaje33[43]  = 8'd32;  // SPACE
			 mensaje33[44]  = 8'd32;  // SPACE
			 mensaje33[45]  = 8'd32;  // SPACE
			 mensaje33[46]  = 8'd32;  // SPACE
			 mensaje33[47]  = 8'd32;  // SPACE
			 mensaje33[48]  = 8'd32;  // SPACE
			 mensaje33[49] = 8'd32;  // SPACE
			 mensaje33[50] = 8'd32;  // SPACE
			 mensaje33[51] = 8'd124;  // |
			 mensaje33[52] = MEMORYB[0];
			 mensaje33[53] = MEMORYB[1];
			 mensaje33[54] = MEMORYB[2];
			 mensaje33[55] = MEMORYB[3];
			 mensaje33[56] = MEMORYB[4];
			 mensaje33[57] = MEMORYB[5];
			 mensaje33[58] = MEMORYB[6];
			 mensaje33[59] = MEMORYB[7]; 
			 mensaje33[60]  = 8'd32;  // SPACE
			 mensaje33[61]  = 8'd124;  // |
			 mensaje33[62] = MEMORYH[0];
			 mensaje33[63] = MEMORYH[1];
			 mensaje33[64] = 8'd124;  // |
			 mensaje33[65]  = 8'd32;  // SPACE
			 mensaje33[66]  = 8'd32;  // SPACE
			 mensaje33[67]  = 8'd32;  // SPACE
			 mensaje33[68]  = 8'd32;  // SPACE
			 mensaje33[69]  = 8'd32;  // SPACE
			 mensaje33[70]  = 8'd124;  // |
			 mensaje33[71]  = 8'd32;  // SPACE
			 mensaje33[72]  = 8'd32;  // SPACE
			 mensaje33[73] = INSTRUCTIONMEM[0];
			 mensaje33[74] = INSTRUCTIONMEM[1];
			 mensaje33[75] = INSTRUCTIONMEM[2];
			 mensaje33[76] = INSTRUCTIONMEM[3]; 
			 mensaje33[77] = 8'd32;  // SPACE
			 mensaje33[78]  = 8'd124;  // |
			 mensaje33[79]  = 8'd32;  // SPACE
			 mensaje33[80] = INSTRUCTIONMEM[4];
			 mensaje33[81] = INSTRUCTIONMEM[5];
			 mensaje33[82] = INSTRUCTIONMEM[6];
			 mensaje33[83] = INSTRUCTIONMEM[7]; 
			 mensaje33[84]  = 8'd32;  // SPACE
			 mensaje33[85]  = 8'd32;  // SPACE
			 mensaje33[86]  = 8'd124;  // |
			 mensaje33[87]  = 8'd32;  // SPACE
			 
			 mensaje34[0]  = 8'd32;  // SPACE
			 mensaje34[1]  = 8'd124; // |
			 mensaje34[2]  = 8'd32;  // SPACE 
			 mensaje34[3] = REGISTER[0];
			 mensaje34[4] = REGISTER[1];
			 mensaje34[5] = REGISTER[2];
			 mensaje34[6] = REGISTER[3]; 
			 mensaje34[7]  = 8'd32;  // SPACE 
			 mensaje34[8]  = 8'd124;  // |
			 mensaje34[9]  = 8'd32;  // SPACE 
			 mensaje34[10] = REGISTER[4];
			 mensaje34[11] = REGISTER[5];
			 mensaje34[12] = REGISTER[6];
			 mensaje34[13] = REGISTER[7]; 
			 mensaje34[14]  = 8'd32;  // SPACE 
			 mensaje34[15]  = 8'd124; // |
			 mensaje34[16]  = 8'd32;  // SPACE
			 mensaje34[17]  = 8'd32;  // SPACE
			 mensaje34[18]  = 8'd32;  // SPACE
			 mensaje34[19]  = 8'd32;  // SPACE
			 mensaje34[20]  = 8'd32;  // SPACE
			 mensaje34[21]  = 8'd32;  // SPACE
			 mensaje34[22]  = 8'd32;  // SPACE
			 mensaje34[23] = 8'd32;  // SPACE
			 mensaje34[24] = 8'd32;  //	SPACE
			 mensaje34[25] = 8'd32;  // SPACE
			 mensaje34[26]  = 8'd32;  // SPACE
			 mensaje34[27]  = 8'd32;  // SPACE
			 mensaje34[28]  = 8'd32;  // SPACE
			 mensaje34[29]  = 8'd32;  // SPACE
			 mensaje34[30]  = 8'd32;  // SPACE
			 mensaje34[31]  = 8'd32;  // SPACE
			 mensaje34[32]  = 8'd32;  // SPACE
			 mensaje34[33]  = 8'd32;  // SPACE
			 mensaje34[34]  = 8'd32;  // SPACE
			 mensaje34[35]  = 8'd32;  // SPACE
			 mensaje34[36] = 8'd32;  // SPACE
			 mensaje34[37] = 8'd32;  // SPACE
			 mensaje34[38] = 8'd32;  // SPACE
			 mensaje34[39]  = 8'd32;  // SPACE
			 mensaje34[40]  = 8'd32;  // SPACE
			 mensaje34[41]  = 8'd32;  // SPACE
			 mensaje34[42]  = 8'd32;  // SPACE
			 mensaje34[43]  = 8'd32;  // SPACE
			 mensaje34[44]  = 8'd32;  // SPACE
			 mensaje34[45]  = 8'd32;  // SPACE
			 mensaje34[46]  = 8'd32;  // SPACE
			 mensaje34[47]  = 8'd32;  // SPACE
			 mensaje34[48]  = 8'd32;  // SPACE
			 mensaje34[49] = 8'd32;  // SPACE
			 mensaje34[50] = 8'd32;  // SPACE
			 mensaje34[51] = 8'd124;  // |
			 mensaje34[52] = MEMORYB[0];
			 mensaje34[53] = MEMORYB[1];
			 mensaje34[54] = MEMORYB[2];
			 mensaje34[55] = MEMORYB[3];
			 mensaje34[56] = MEMORYB[4];
			 mensaje34[57] = MEMORYB[5];
			 mensaje34[58] = MEMORYB[6];
			 mensaje34[59] = MEMORYB[7]; 
			 mensaje34[60]  = 8'd32;  // SPACE
			 mensaje34[61]  = 8'd124;  // |
			 mensaje34[62] = MEMORYH[0];
			 mensaje34[63] = MEMORYH[1];
			 mensaje34[64] = 8'd124;  // |
			 mensaje34[65]  = 8'd32;  // SPACE
			 mensaje34[66]  = 8'd32;  // SPACE
			 mensaje34[67]  = 8'd32;  // SPACE
			 mensaje34[68]  = 8'd32;  // SPACE
			 mensaje34[69]  = 8'd32;  // SPACE
			 mensaje34[70]  = 8'd124;  // |
			 mensaje34[71]  = 8'd32;  // SPACE
			 mensaje34[72]  = 8'd32;  // SPACE
			 mensaje34[73] = INSTRUCTIONMEM[0];
			 mensaje34[74] = INSTRUCTIONMEM[1];
			 mensaje34[75] = INSTRUCTIONMEM[2];
			 mensaje34[76] = INSTRUCTIONMEM[3]; 
			 mensaje34[77] = 8'd32;  // SPACE
			 mensaje34[78]  = 8'd124;  // |
			 mensaje34[79]  = 8'd32;  // SPACE
			 mensaje34[80] = INSTRUCTIONMEM[4];
			 mensaje34[81] = INSTRUCTIONMEM[5];
			 mensaje34[82] = INSTRUCTIONMEM[6];
			 mensaje34[83] = INSTRUCTIONMEM[7]; 
			 mensaje34[84]  = 8'd32;  // SPACE
			 mensaje34[85]  = 8'd32;  // SPACE
			 mensaje34[86]  = 8'd124;  // |
			 mensaje34[87]  = 8'd32;  // SPACE
			 
			 mensaje35[0]  = 8'd32;  // SPACE
			 mensaje35[1]  = 8'd124; // |
			 mensaje35[2]  = 8'd95;  // _
			 mensaje35[3]  = 8'd95;  // _
			 mensaje35[4]  = 8'd95;  // _
			 mensaje35[5]  = 8'd95;  // _
			 mensaje35[6]  = 8'd95;  // _
			 mensaje35[7]  = 8'd95;  // _
			 mensaje35[8]  = 8'd124;  // |
			 mensaje35[9]  = 8'd95;  // _
			 mensaje35[10] = 8'd95;  // _
			 mensaje35[11] = 8'd95;  // _
			 mensaje35[12] = 8'd95;  // _
			 mensaje35[13]  = 8'd95;  // _
			 mensaje35[14]  = 8'd95;  // _
			 mensaje35[15]  = 8'd124; // |
			 mensaje35[16]  = 8'd32;  // SPACE
			 mensaje35[17]  = 8'd32;  // SPACE
			 mensaje35[18]  = 8'd32;  // SPACE
			 mensaje35[19]  = 8'd32;  // SPACE
			 mensaje35[20]  = 8'd32;  // SPACE
			 mensaje35[21]  = 8'd32;  // SPACE
			 mensaje35[22]  = 8'd32;  // SPACE
			 mensaje35[23] = 8'd32;  // SPACE
			 mensaje35[24] = 8'd32;  //	SPACE
			 mensaje35[25] = 8'd32;  // SPACE
			 mensaje35[26]  = 8'd32;  // SPACE
			 mensaje35[27]  = 8'd32;  // SPACE
			 mensaje35[28]  = 8'd32;  // SPACE
			 mensaje35[29]  = 8'd32;  // SPACE
			 mensaje35[30]  = 8'd32;  // SPACE
			 mensaje35[31]  = 8'd32;  // SPACE
			 mensaje35[32]  = 8'd32;  // SPACE
			 mensaje35[33]  = 8'd32;  // SPACE
			 mensaje35[34]  = 8'd32;  // SPACE
			 mensaje35[35]  = 8'd32;  // SPACE
			 mensaje35[36] = 8'd32;  // SPACE
			 mensaje35[37] = 8'd32;  // SPACE
			 mensaje35[38] = 8'd32;  // SPACE
			 mensaje35[39]  = 8'd32;  // SPACE
			 mensaje35[40]  = 8'd32;  // SPACE
			 mensaje35[41]  = 8'd32;  // SPACE
			 mensaje35[42]  = 8'd32;  // SPACE
			 mensaje35[43]  = 8'd32;  // SPACE
			 mensaje35[44]  = 8'd32;  // SPACE
			 mensaje35[45]  = 8'd32;  // SPACE
			 mensaje35[46]  = 8'd32;  // SPACE
			 mensaje35[47]  = 8'd32;  // SPACE
			 mensaje35[48]  = 8'd32;  // SPACE
			 mensaje35[49] = 8'd32;  // SPACE
			 mensaje35[50] = 8'd32;  // SPACE
			 mensaje35[51] = 8'd124;  // |
			 mensaje35[52] = MEMORYB[0];
			 mensaje35[53] = MEMORYB[1];
			 mensaje35[54] = MEMORYB[2];
			 mensaje35[55] = MEMORYB[3];
			 mensaje35[56] = MEMORYB[4];
			 mensaje35[57] = MEMORYB[5];
			 mensaje35[58] = MEMORYB[6];
			 mensaje35[59] = MEMORYB[7]; 
			 mensaje35[60]  = 8'd32;  // SPACE
			 mensaje35[61]  = 8'd124;  // |
			 mensaje35[62] = MEMORYH[0];
			 mensaje35[63] = MEMORYH[1]; 
			 mensaje35[64] = 8'd124;  // |
			 mensaje35[65]  = 8'd32;  // SPACE
			 mensaje35[66]  = 8'd32;  // SPACE
			 mensaje35[67]  = 8'd32;  // SPACE
			 mensaje35[68]  = 8'd32;  // SPACE
			 mensaje35[69]  = 8'd32;  // SPACE
			 mensaje35[70]  = 8'd124;  // |
			 mensaje35[71]  = 8'd32;  // SPACE
			 mensaje35[72]  = 8'd32;  // SPACE
			 mensaje35[73] = INSTRUCTIONMEM[0];
			 mensaje35[74] = INSTRUCTIONMEM[1];
			 mensaje35[75] = INSTRUCTIONMEM[2];
			 mensaje35[76] = INSTRUCTIONMEM[3];
			 mensaje35[77] = 8'd32;  // SPACE
			 mensaje35[78]  = 8'd124;  // |
			 mensaje35[79]  = 8'd32;  // SPACE
			 mensaje35[80] = INSTRUCTIONMEM[4];
			 mensaje35[81] = INSTRUCTIONMEM[5];
			 mensaje35[82] = INSTRUCTIONMEM[6];
			 mensaje35[83] = INSTRUCTIONMEM[7];  
			 mensaje35[84]  = 8'd32;  // SPACE
			 mensaje35[85]  = 8'd32;  // SPACE
			 mensaje35[86]  = 8'd124;  // |
			 mensaje35[87]  = 8'd32;  // SPACE
			 
			 mensaje36[0]  = 8'd32;  // SPACE
			 mensaje36[1]  = 8'd32; // SPACE
			 mensaje36[2]  = 8'd32;  // SPACE
			 mensaje36[3]  = 8'd32;  // SPACE
			 mensaje36[4]  = 8'd32;  // SPACE
			 mensaje36[5]  = 8'd32;  // SPACE
			 mensaje36[6]  = 8'd32;  // SPACE
			 mensaje36[7]  = 8'd32;  // SPACE
			 mensaje36[8]  = 8'd32;  // SPACE
			 mensaje36[9]  = 8'd32;  // SPACE
			 mensaje36[10] = 8'd32;  // SPACE
			 mensaje36[11] = 8'd32;  // SPACE
			 mensaje36[12] = 8'd32;  // SPACE
			 mensaje36[13]  = 8'd32;  // SPACE
			 mensaje36[14]  = 8'd32;  // SPACE
			 mensaje36[15]  = 8'd32; // SPACE
			 mensaje36[16]  = 8'd32;  // SPACE
			 mensaje36[17]  = 8'd32;  // SPACE
			 mensaje36[18]  = 8'd32;  // SPACE
			 mensaje36[19]  = 8'd32;  // SPACE
			 mensaje36[20]  = 8'd32;  // SPACE
			 mensaje36[21]  = 8'd32;  // SPACE
			 mensaje36[22]  = 8'd32;  // SPACE
			 mensaje36[23] = 8'd32;  // SPACE
			 mensaje36[24] = 8'd32;  //	SPACE
			 mensaje36[25] = 8'd32;  // SPACE
			 mensaje36[26]  = 8'd32;  // SPACE
			 mensaje36[27]  = 8'd32;  // SPACE
			 mensaje36[28]  = 8'd32;  // SPACE
			 mensaje36[29]  = 8'd32;  // SPACE
			 mensaje36[30]  = 8'd32;  // SPACE
			 mensaje36[31]  = 8'd32;  // SPACE
			 mensaje36[32]  = 8'd32;  // SPACE
			 mensaje36[33]  = 8'd32;  // SPACE
			 mensaje36[34]  = 8'd32;  // SPACE
			 mensaje36[35]  = 8'd32;  // SPACE
			 mensaje36[36] = 8'd32;  // SPACE
			 mensaje36[37] = 8'd32;  // SPACE
			 mensaje36[38] = 8'd32;  // SPACE
			 mensaje36[39]  = 8'd32;  // SPACE
			 mensaje36[40]  = 8'd32;  // SPACE
			 mensaje36[41]  = 8'd32;  // SPACE
			 mensaje36[42]  = 8'd32;  // SPACE
			 mensaje36[43]  = 8'd32;  // SPACE
			 mensaje36[44]  = 8'd32;  // SPACE
			 mensaje36[45]  = 8'd32;  // SPACE
			 mensaje36[46]  = 8'd32;  // SPACE
			 mensaje36[47]  = 8'd32;  // SPACE
			 mensaje36[48]  = 8'd32;  // SPACE
			 mensaje36[49] = 8'd32;  // SPACE
			 mensaje36[50] = 8'd32;  // SPACE
			 mensaje36[51] = 8'd124;  // |
			 mensaje36[52] = MEMORYB[0];
			 mensaje36[53] = MEMORYB[1];
			 mensaje36[54] = MEMORYB[2];
			 mensaje36[55] = MEMORYB[3];
			 mensaje36[56] = MEMORYB[4];
			 mensaje36[57] = MEMORYB[5];
			 mensaje36[58] = MEMORYB[6];
			 mensaje36[59] = MEMORYB[7]; 
			 mensaje36[60]  = 8'd32;  // SPACE
			 mensaje36[61]  = 8'd124;  // |
			 mensaje36[62] = MEMORYH[0];
			 mensaje36[63] = MEMORYH[1]; 
			 mensaje36[64] = 8'd124;  // |
			 mensaje36[65]  = 8'd32;  // SPACE
			 mensaje36[66]  = 8'd32;  // SPACE
			 mensaje36[67]  = 8'd32;  // SPACE
			 mensaje36[68]  = 8'd32;  // SPACE
			 mensaje36[69]  = 8'd32;  // SPACE
			 mensaje36[70]  = 8'd124;  // |
			 mensaje36[71]  = 8'd32;  // SPACE
			 mensaje36[72]  = 8'd32;  // SPACE
			 mensaje36[73] = INSTRUCTIONMEM[0];
			 mensaje36[74] = INSTRUCTIONMEM[1];
			 mensaje36[75] = INSTRUCTIONMEM[2];
			 mensaje36[76] = INSTRUCTIONMEM[3];
			 mensaje36[77] = 8'd32;  // SPACE
			 mensaje36[78]  = 8'd124;  // |
			 mensaje36[79]  = 8'd32;  // SPACE
			 mensaje36[80] = INSTRUCTIONMEM[4];
			 mensaje36[81] = INSTRUCTIONMEM[5];
			 mensaje36[82] = INSTRUCTIONMEM[6];
			 mensaje36[83] = INSTRUCTIONMEM[7];  
			 mensaje36[84]  = 8'd32;  // SPACE
			 mensaje36[85]  = 8'd32;  // SPACE
			 mensaje36[86]  = 8'd124;  // |
			 mensaje36[87]  = 8'd32;  // SPACE
			 
			 mensaje37[0]  = 8'd32;  // SPACE
			 mensaje37[1]  = 8'd82; // R
			 mensaje37[2]  = 8'd83;  // S
			 mensaje37[3]  = 8'd49;  // 1
			 mensaje37[4]  = 8'd61;  // =
			 mensaje37[5] = RS1[0];
			 mensaje37[6] = RS1[1];
			 mensaje37[7]  = 8'd32;  // SPACE
			 mensaje37[8]  = 8'd68;  // D
			 mensaje37[9]  = 8'd65;  // A
			 mensaje37[10] = 8'd84;  // T
			 mensaje37[11] = 8'd65;  // A
			 mensaje37[12] = 8'd82;  // R
			 mensaje37[13]  = 8'd83;  // S
			 mensaje37[14]  = 8'd49;  // 1
			 mensaje37[15]  = 8'd61; // =
			 mensaje37[16] = DATARS1[0];
			 mensaje37[17] = DATARS1[1];
			 mensaje37[18] = DATARS1[2];
			 mensaje37[19] = DATARS1[3];
			 mensaje37[20] = DATARS1[4];
			 mensaje37[21] = DATARS1[5];
			 mensaje37[22] = DATARS1[6];
			 mensaje37[23] = DATARS1[7];
			 mensaje37[24] = 8'd32;  // SPACE
			 mensaje37[25] = 8'd32;  // SPACE
			 mensaje37[26]  = 8'd32;  // SPACE
			 mensaje37[27]  = 8'd32;  // SPACE
			 mensaje37[28]  = 8'd32;  // SPACE
			 mensaje37[29]  = 8'd32;  // SPACE
			 mensaje37[30]  = 8'd32;  // SPACE
			 mensaje37[31]  = 8'd32;  // SPACE
			 mensaje37[32]  = 8'd65;  // A
			 mensaje37[33]  = 8'd76;  // L
			 mensaje37[34]  = 8'd85;  // U
			 mensaje37[35]  = 8'd82;  // R
			 mensaje37[36] = 8'd69;  // E
			 mensaje37[37] = 8'd83;  // S
			 mensaje37[38] = 8'd61;  // =
			 mensaje37[39] = ALURES[0];
			 mensaje37[40] = ALURES[1];
			 mensaje37[41] = ALURES[2];
			 mensaje37[42] = ALURES[3];
			 mensaje37[43] = ALURES[4];
			 mensaje37[44] = ALURES[5];
			 mensaje37[45] = ALURES[6];
			 mensaje37[46] = ALURES[7]; 
			 mensaje37[47]  = 8'd32;  // SPACE
			 mensaje37[48]  = 8'd32;  // SPACE
			 mensaje37[49] = 8'd32;  // SPACE
			 mensaje37[50] = 8'd32;  // SPACE
			 mensaje37[51] = 8'd124;  // |
			 mensaje37[52] = MEMORYB[0];
			 mensaje37[53] = MEMORYB[1];
			 mensaje37[54] = MEMORYB[2];
			 mensaje37[55] = MEMORYB[3];
			 mensaje37[56] = MEMORYB[4];
			 mensaje37[57] = MEMORYB[5];
			 mensaje37[58] = MEMORYB[6];
			 mensaje37[59] = MEMORYB[7];
			 mensaje37[60]  = 8'd32;  // SPACE
			 mensaje37[61]  = 8'd124;  // |
			 mensaje37[62] = MEMORYH[0];
			 mensaje37[63] = MEMORYH[1]; 
			 mensaje37[64] = 8'd124;  // |
			 mensaje37[65]  = 8'd32;  // SPACE
			 mensaje37[66]  = 8'd32;  // SPACE
			 mensaje37[67]  = 8'd32;  // SPACE
			 mensaje37[68]  = 8'd32;  // SPACE
			 mensaje37[69]  = 8'd32;  // SPACE
			 mensaje37[70]  = 8'd124;  // |
			 mensaje37[71]  = 8'd32;  // SPACE
			 mensaje37[72]  = 8'd32;  // SPACE
			 mensaje37[73] = INSTRUCTIONMEM[0];
			 mensaje37[74] = INSTRUCTIONMEM[1];
			 mensaje37[75] = INSTRUCTIONMEM[2];
			 mensaje37[76] = INSTRUCTIONMEM[3];
			 mensaje37[77] = 8'd32;  // SPACE
			 mensaje37[78]  = 8'd124;  // |
			 mensaje37[79]  = 8'd32;  // SPACE
			 mensaje37[80] = INSTRUCTIONMEM[4];
			 mensaje37[81] = INSTRUCTIONMEM[5];
			 mensaje37[82] = INSTRUCTIONMEM[6];
			 mensaje37[83] = INSTRUCTIONMEM[7]; 
			 mensaje37[84]  = 8'd32;  // SPACE
			 mensaje37[85]  = 8'd32;  // SPACE
			 mensaje37[86]  = 8'd124;  // |
			 mensaje37[87]  = 8'd32;  // SPACE
			 
			 mensaje38[0]  = 8'd32;  // SPACE
			 mensaje38[1]  = 8'd32; // SPACE
			 mensaje38[2]  = 8'd32;  // SPACE
			 mensaje38[3]  = 8'd32;  // SPACE
			 mensaje38[4]  = 8'd32;  // SPACE
			 mensaje38[5]  = 8'd32;  // SPACE
			 mensaje38[6]  = 8'd32;  // SPACE
			 mensaje38[7]  = 8'd32;  // SPACE
			 mensaje38[8]  = 8'd32;  // SPACE
			 mensaje38[9]  = 8'd32;  // SPACE
			 mensaje38[10] = 8'd32;  // SPACE
			 mensaje38[11] = 8'd32;  // SPACE
			 mensaje38[12] = 8'd32;  // SPACE
			 mensaje38[13]  = 8'd32;  // SPACE
			 mensaje38[14]  = 8'd32;  // SPACE
			 mensaje38[15]  = 8'd32; // SPACE
			 mensaje38[16]  = 8'd32;  // SPACE
			 mensaje38[17]  = 8'd32;  // SPACE
			 mensaje38[18]  = 8'd32;  // SPACE
			 mensaje38[19]  = 8'd32;  // SPACE
			 mensaje38[20]  = 8'd32;  // SPACE
			 mensaje38[21]  = 8'd32;  // SPACE
			 mensaje38[22]  = 8'd32;  // SPACE
			 mensaje38[23] = 8'd32;  // SPACE
			 mensaje38[24] = 8'd32;  //	SPACE
			 mensaje38[25] = 8'd32;  // SPACE
			 mensaje38[26]  = 8'd32;  // SPACE
			 mensaje38[27]  = 8'd32;  // SPACE
			 mensaje38[28]  = 8'd32;  // SPACE
			 mensaje38[29]  = 8'd32;  // SPACE
			 mensaje38[30]  = 8'd32;  // SPACE
			 mensaje38[31]  = 8'd32;  // SPACE
			 mensaje38[32]  = 8'd32;  // SPACE
			 mensaje38[33]  = 8'd32;  // SPACE
			 mensaje38[34]  = 8'd32;  // SPACE
			 mensaje38[35]  = 8'd32;  // SPACE
			 mensaje38[36] = 8'd32;  // SPACE
			 mensaje38[37] = 8'd32;  // SPACE
			 mensaje38[38] = 8'd32;  // SPACE
			 mensaje38[39]  = 8'd32;  // SPACE
			 mensaje38[40]  = 8'd32;  // SPACE
			 mensaje38[41]  = 8'd32;  // SPACE
			 mensaje38[42]  = 8'd32;  // SPACE
			 mensaje38[43]  = 8'd32;  // SPACE
			 mensaje38[44]  = 8'd32;  // SPACE
			 mensaje38[45]  = 8'd32;  // SPACE
			 mensaje38[46]  = 8'd32;  // SPACE
			 mensaje38[47]  = 8'd32;  // SPACE
			 mensaje38[48]  = 8'd32;  // SPACE
			 mensaje38[49] = 8'd32;  // SPACE
			 mensaje38[50] = 8'd32;  // SPACE
			 mensaje38[51] = 8'd124;  // |
			 mensaje38[52] = MEMORYB[0];
			 mensaje38[53] = MEMORYB[1];
			 mensaje38[54] = MEMORYB[2];
			 mensaje38[55] = MEMORYB[3];
			 mensaje38[56] = MEMORYB[4];
			 mensaje38[57] = MEMORYB[5];
			 mensaje38[58] = MEMORYB[6];
			 mensaje38[59] = MEMORYB[7]; 
			 mensaje38[60]  = 8'd32;  // SPACE
			 mensaje38[61]  = 8'd124;  // |
			 mensaje38[62] = MEMORYH[0];
			 mensaje38[63] = MEMORYH[1]; 
			 mensaje38[64] = 8'd124;  // |
			 mensaje38[65]  = 8'd32;  // SPACE
			 mensaje38[66]  = 8'd32;  // SPACE
			 mensaje38[67]  = 8'd32;  // SPACE
			 mensaje38[68]  = 8'd32;  // SPACE
			 mensaje38[69]  = 8'd32;  // SPACE
			 mensaje38[70]  = 8'd124;  // |
			 mensaje38[71]  = 8'd32;  // SPACE
			 mensaje38[72]  = 8'd32;  // SPACE
			 mensaje38[73] = INSTRUCTIONMEM[0];
			 mensaje38[74] = INSTRUCTIONMEM[1];
			 mensaje38[75] = INSTRUCTIONMEM[2];
			 mensaje38[76] = INSTRUCTIONMEM[3];
			 mensaje38[77] = 8'd32;  // SPACE
			 mensaje38[78]  = 8'd124;  // |
			 mensaje38[79]  = 8'd32;  // SPACE
			 mensaje38[80] = INSTRUCTIONMEM[4];
			 mensaje38[81] = INSTRUCTIONMEM[5];
			 mensaje38[82] = INSTRUCTIONMEM[6];
			 mensaje38[83] = INSTRUCTIONMEM[7];  
			 mensaje38[84]  = 8'd32;  // SPACE
			 mensaje38[85]  = 8'd32;  // SPACE
			 mensaje38[86]  = 8'd124;  // |
			 mensaje38[87]  = 8'd32;  // SPACE
			 
			 mensaje39[0]  = 8'd32;  // SPACE
			 mensaje39[1]  = 8'd82; // R
			 mensaje39[2]  = 8'd83;  // S
			 mensaje39[3]  = 8'd50;  // 2
			 mensaje39[4]  = 8'd61;  // =
			 mensaje39[5] = RS2[0];
			 mensaje39[6] = RS2[1];
			 mensaje39[7]  = 8'd32;  // SPACE
			 mensaje39[8]  = 8'd68;  // D
			 mensaje39[9]  = 8'd65;  // A
			 mensaje39[10] = 8'd84;  // T
			 mensaje39[11] = 8'd65;  // A
			 mensaje39[12] = 8'd82;  // R
			 mensaje39[13]  = 8'd83;  // S
			 mensaje39[14]  = 8'd50;  // 2
			 mensaje39[15]  = 8'd61; // =
			 mensaje39[16] = DATARS2[0];
			 mensaje39[17] = DATARS2[1];
			 mensaje39[18] = DATARS2[2];
			 mensaje39[19] = DATARS2[3];
			 mensaje39[20] = DATARS2[4];
			 mensaje39[21] = DATARS2[5];
			 mensaje39[22] = DATARS2[6];
			 mensaje39[23] = DATARS2[7];
			 mensaje39[24] = 8'd32;  // SPACE
			 mensaje39[25] = 8'd32;  // SPACE
			 mensaje39[26]  = 8'd32;  // SPACE
			 mensaje39[27]  = 8'd32;  // SPACE
			 mensaje39[28]  = 8'd32;  // SPACE
			 mensaje39[29]  = 8'd32;  // SPACE
			 mensaje39[30]  = 8'd32;  // SPACE
			 mensaje39[31]  = 8'd32;  // SPACE
			 mensaje39[32]  = 8'd65;  // A
			 mensaje39[33]  = 8'd76;  // L
			 mensaje39[34]  = 8'd85;  // U
			 mensaje39[35]  = 8'd79;  // O
			 mensaje39[36] = 8'd80;  // P
			 mensaje39[37] = 8'd61;  // =
			 mensaje39[38] = ALUOP[0];
			 mensaje39[39] = ALUOP[1];
			 mensaje39[40] = ALUOP[2];
			 mensaje39[41] = ALUOP[3];
			 mensaje39[42]  = 8'd32;  // SPACE 
			 mensaje39[43]  = 8'd32;  // SPACE
			 mensaje39[44]  = 8'd32;  // SPACE
			 mensaje39[45]  = 8'd32;  // SPACE
			 mensaje39[46]  = 8'd32;  // SPACE
			 mensaje39[47]  = 8'd32;  // SPACE
			 mensaje39[48]  = 8'd32;  // SPACE
			 mensaje39[49] = 8'd32;  // SPACE
			 mensaje39[50] = 8'd32;  // SPACE
			 mensaje39[51] = 8'd124;  // |
			 mensaje39[52] = MEMORYB[0];
			 mensaje39[53] = MEMORYB[1];
			 mensaje39[54] = MEMORYB[2];
			 mensaje39[55] = MEMORYB[3];
			 mensaje39[56] = MEMORYB[4];
			 mensaje39[57] = MEMORYB[5];
			 mensaje39[58] = MEMORYB[6];
			 mensaje39[59] = MEMORYB[7];
			 mensaje39[60]  = 8'd32;  // SPACE
			 mensaje39[61]  = 8'd124;  // |
			 mensaje39[62] = MEMORYH[0];
			 mensaje39[63] = MEMORYH[1];
			 mensaje39[64] = 8'd124;  // |
			 mensaje39[65]  = 8'd32;  // SPACE
			 mensaje39[66]  = 8'd32;  // SPACE
			 mensaje39[67]  = 8'd32;  // SPACE
			 mensaje39[68]  = 8'd32;  // SPACE
			 mensaje39[69]  = 8'd32;  // SPACE
			 mensaje39[70]  = 8'd124;  // |
			 mensaje39[71]  = 8'd32;  // SPACE
			 mensaje39[72]  = 8'd32;  // SPACE
			 mensaje39[73] = INSTRUCTIONMEM[0];
			 mensaje39[74] = INSTRUCTIONMEM[1];
			 mensaje39[75] = INSTRUCTIONMEM[2];
			 mensaje39[76] = INSTRUCTIONMEM[3];
			 mensaje39[77] = 8'd32;  // SPACE
			 mensaje39[78]  = 8'd124;  // |
			 mensaje39[79]  = 8'd32;  // SPACE
			 mensaje39[80] = INSTRUCTIONMEM[4];
			 mensaje39[81] = INSTRUCTIONMEM[5];
			 mensaje39[82] = INSTRUCTIONMEM[6];
			 mensaje39[83] = INSTRUCTIONMEM[7];
			 mensaje39[84]  = 8'd32;  // SPACE
			 mensaje39[85]  = 8'd32;  // SPACE
			 mensaje39[86]  = 8'd124;  // |
			 mensaje39[87]  = 8'd32;  // SPACE
			 
			 mensaje40[0]  = 8'd32;  // SPACE
			 mensaje40[1]  = 8'd32; // SPACE
			 mensaje40[2]  = 8'd32;  // SPACE
			 mensaje40[3]  = 8'd32;  // SPACE
			 mensaje40[4]  = 8'd32;  // SPACE
			 mensaje40[5]  = 8'd32;  // SPACE
			 mensaje40[6]  = 8'd32;  // SPACE
			 mensaje40[7]  = 8'd32;  // SPACE
			 mensaje40[8]  = 8'd32;  // SPACE
			 mensaje40[9]  = 8'd32;  // SPACE
			 mensaje40[10] = 8'd32;  // SPACE
			 mensaje40[11] = 8'd32;  // SPACE
			 mensaje40[12] = 8'd32;  // SPACE
			 mensaje40[13]  = 8'd32;  // SPACE
			 mensaje40[14]  = 8'd32;  // SPACE
			 mensaje40[15]  = 8'd32; // SPACE
			 mensaje40[16]  = 8'd32;  // SPACE
			 mensaje40[17]  = 8'd32;  // SPACE
			 mensaje40[18]  = 8'd32;  // SPACE
			 mensaje40[19]  = 8'd32;  // SPACE
			 mensaje40[20]  = 8'd32;  // SPACE
			 mensaje40[21]  = 8'd32;  // SPACE
			 mensaje40[22]  = 8'd32;  // SPACE
			 mensaje40[23] = 8'd32;  // SPACE
			 mensaje40[24] = 8'd32;  //	SPACE
			 mensaje40[25] = 8'd32;  // SPACE
			 mensaje40[26]  = 8'd32;  // SPACE
			 mensaje40[27]  = 8'd32;  // SPACE
			 mensaje40[28]  = 8'd32;  // SPACE
			 mensaje40[29]  = 8'd32;  // SPACE
			 mensaje40[30]  = 8'd32;  // SPACE
			 mensaje40[31]  = 8'd32;  // SPACE
			 mensaje40[32]  = 8'd32;  // SPACE
			 mensaje40[33]  = 8'd32;  // SPACE
			 mensaje40[34]  = 8'd32;  // SPACE
			 mensaje40[35]  = 8'd32;  // SPACE
			 mensaje40[36] = 8'd32;  // SPACE
			 mensaje40[37] = 8'd32;  // SPACE
			 mensaje40[38] = 8'd32;  // SPACE
			 mensaje40[39]  = 8'd32;  // SPACE
			 mensaje40[40]  = 8'd32;  // SPACE
			 mensaje40[41]  = 8'd32;  // SPACE
			 mensaje40[42]  = 8'd32;  // SPACE
			 mensaje40[43]  = 8'd32;  // SPACE
			 mensaje40[44]  = 8'd32;  // SPACE
			 mensaje40[45]  = 8'd32;  // SPACE
			 mensaje40[46]  = 8'd32;  // SPACE
			 mensaje40[47]  = 8'd32;  // SPACE
			 mensaje40[48]  = 8'd32;  // SPACE
			 mensaje40[49] = 8'd32;  // SPACE
			 mensaje40[50] = 8'd32;  // SPACE
			 mensaje40[51] = 8'd124;  // |
			 mensaje40[52] = MEMORYB[0];
			 mensaje40[53] = MEMORYB[1];
			 mensaje40[54] = MEMORYB[2];
			 mensaje40[55] = MEMORYB[3];
			 mensaje40[56] = MEMORYB[4];
			 mensaje40[57] = MEMORYB[5];
			 mensaje40[58] = MEMORYB[6];
			 mensaje40[59] = MEMORYB[7]; 
			 mensaje40[60]  = 8'd32;  // SPACE
			 mensaje40[61]  = 8'd124;  // |
			 mensaje40[62] = MEMORYH[0];
			 mensaje40[63] = MEMORYH[1]; 
			 mensaje40[64] = 8'd124;  // |
			 mensaje40[65]  = 8'd32;  // SPACE
			 mensaje40[66]  = 8'd32;  // SPACE
			 mensaje40[67]  = 8'd32;  // SPACE
			 mensaje40[68]  = 8'd32;  // SPACE
			 mensaje40[69]  = 8'd32;  // SPACE
			 mensaje40[70]  = 8'd124;  // |
			 mensaje40[71]  = 8'd32;  // SPACE
			 mensaje40[72]  = 8'd32;  // SPACE
			 mensaje40[73] = INSTRUCTIONMEM[0];
			 mensaje40[74] = INSTRUCTIONMEM[1];
			 mensaje40[75] = INSTRUCTIONMEM[2];
			 mensaje40[76] = INSTRUCTIONMEM[3];
			 mensaje40[77] = 8'd32;  // SPACE
			 mensaje40[78]  = 8'd124;  // |
			 mensaje40[79]  = 8'd32;  // SPACE
			 mensaje40[80] = INSTRUCTIONMEM[4];
			 mensaje40[81] = INSTRUCTIONMEM[5];
			 mensaje40[82] = INSTRUCTIONMEM[6];
			 mensaje40[83] = INSTRUCTIONMEM[7];  
			 mensaje40[84]  = 8'd32;  // SPACE
			 mensaje40[85]  = 8'd32;  // SPACE
			 mensaje40[86]  = 8'd124;  // |
			 mensaje40[87]  = 8'd32;  // SPACE
			 
			 mensaje41[0]  = 8'd32;  // SPACE
			 mensaje41[1]  = 8'd82; // R
			 mensaje41[2]  = 8'd68;  // D
			 mensaje41[3]  = 8'd32;  // SPACE
			 mensaje41[4]  = 8'd61;  // =
			 mensaje41[5] = RD[0];
			 mensaje41[6] = RD[1];
			 mensaje41[7]  = 8'd32;  // SPACE
			 mensaje41[8]  = 8'd68;  // D
			 mensaje41[9]  = 8'd65;  // A
			 mensaje41[10] = 8'd84;  // T
			 mensaje41[11] = 8'd65;  // A
			 mensaje41[12] = 8'd82;  // R
			 mensaje41[13]  = 8'd68;  // D
			 mensaje41[14]  = 8'd32;  // SPACE
			 mensaje41[15]  = 8'd61; // =
			 mensaje41[16] = DATAWR[0];
			 mensaje41[17] = DATAWR[1];
			 mensaje41[18] = DATAWR[2];
			 mensaje41[19] = DATAWR[3];
			 mensaje41[20] = DATAWR[4];
			 mensaje41[21] = DATAWR[5];
			 mensaje41[22] = DATAWR[6];
			 mensaje41[23] = DATAWR[7];
			 mensaje41[24] = 8'd32;  // SPACE
			 mensaje41[25] = 8'd32;  // SPACE
			 mensaje41[26]  = 8'd32;  // SPACE
			 mensaje41[27]  = 8'd32;  // SPACE
			 mensaje41[28]  = 8'd32;  // SPACE
			 mensaje41[29]  = 8'd32;  // SPACE
			 mensaje41[30]  = 8'd32;  // SPACE
			 mensaje41[31]  = 8'd32;  // SPACE
			 mensaje41[32]  = 8'd32;  // SPACE
			 mensaje41[33]  = 8'd32;  // SPACE
			 mensaje41[34]  = 8'd32;  // SPACE
			 mensaje41[35]  = 8'd32;  // SPACE
			 mensaje41[36] = 8'd32;  // SPACE
			 mensaje41[37] = 8'd32;  // SPACE
			 mensaje41[38] = 8'd32;  // SPACE
			 mensaje41[39]  = 8'd32;  // SPACE
			 mensaje41[40]  = 8'd32;  // SPACE
			 mensaje41[41]  = 8'd32;  // SPACE
			 mensaje41[42]  = 8'd32;  // SPACE 
			 mensaje41[43]  = 8'd32;  // SPACE
			 mensaje41[44]  = 8'd32;  // SPACE
			 mensaje41[45]  = 8'd32;  // SPACE
			 mensaje41[46]  = 8'd32;  // SPACE
			 mensaje41[47]  = 8'd32;  // SPACE
			 mensaje41[48]  = 8'd32;  // SPACE
			 mensaje41[49] = 8'd32;  // SPACE
			 mensaje41[50] = 8'd32;  // SPACE
			 mensaje41[51] = 8'd124;  // |
			 mensaje41[52] = MEMORYB[0];
			 mensaje41[53] = MEMORYB[1];
			 mensaje41[54] = MEMORYB[2];
			 mensaje41[55] = MEMORYB[3];
			 mensaje41[56] = MEMORYB[4];
			 mensaje41[57] = MEMORYB[5];
			 mensaje41[58] = MEMORYB[6];
			 mensaje41[59] = MEMORYB[7];
			 mensaje41[60]  = 8'd32;  // SPACE
			 mensaje41[61]  = 8'd124;  // |
			 mensaje41[62] = MEMORYH[0];
			 mensaje41[63] = MEMORYH[1];
			 mensaje41[64] = 8'd124;  // |
			 mensaje41[65]  = 8'd32;  // SPACE
			 mensaje41[66]  = 8'd32;  // SPACE
			 mensaje41[67]  = 8'd32;  // SPACE
			 mensaje41[68]  = 8'd32;  // SPACE
			 mensaje41[69]  = 8'd32;  // SPACE
			 mensaje41[70]  = 8'd124;  // |
			 mensaje41[71]  = 8'd32;  // SPACE
			 mensaje41[72]  = 8'd32;  // SPACE
			 mensaje41[73] = INSTRUCTIONMEM[0];
			 mensaje41[74] = INSTRUCTIONMEM[1];
			 mensaje41[75] = INSTRUCTIONMEM[2];
			 mensaje41[76] = INSTRUCTIONMEM[3];
			 mensaje41[77] = 8'd32;  // SPACE
			 mensaje41[78]  = 8'd124;  // |
			 mensaje41[79]  = 8'd32;  // SPACE
			 mensaje41[80] = INSTRUCTIONMEM[4];
			 mensaje41[81] = INSTRUCTIONMEM[5];
			 mensaje41[82] = INSTRUCTIONMEM[6];
			 mensaje41[83] = INSTRUCTIONMEM[7];
			 mensaje41[84]  = 8'd32;  // SPACE
			 mensaje41[85]  = 8'd32;  // SPACE
			 mensaje41[86]  = 8'd124;  // |
			 mensaje41[87]  = 8'd32;  // SPACE
			 
			 mensaje42[0]  = 8'd32;  // SPACE
			 mensaje42[1]  = 8'd32; // SPACE
			 mensaje42[2]  = 8'd32;  // SPACE
			 mensaje42[3]  = 8'd32;  // SPACE
			 mensaje42[4]  = 8'd32;  // SPACE
			 mensaje42[5]  = 8'd32;  // SPACE
			 mensaje42[6]  = 8'd32;  // SPACE
			 mensaje42[7]  = 8'd32;  // SPACE
			 mensaje42[8]  = 8'd32;  // SPACE
			 mensaje42[9]  = 8'd32;  // SPACE
			 mensaje42[10] = 8'd32;  // SPACE
			 mensaje42[11] = 8'd32;  // SPACE
			 mensaje42[12] = 8'd32;  // SPACE
			 mensaje42[13]  = 8'd32;  // SPACE
			 mensaje42[14]  = 8'd32;  // SPACE
			 mensaje42[15]  = 8'd32; // SPACE
			 mensaje42[16]  = 8'd32;  // SPACE
			 mensaje42[17]  = 8'd32;  // SPACE
			 mensaje42[18]  = 8'd32;  // SPACE
			 mensaje42[19]  = 8'd32;  // SPACE
			 mensaje42[20]  = 8'd32;  // SPACE
			 mensaje42[21]  = 8'd32;  // SPACE
			 mensaje42[22]  = 8'd32;  // SPACE
			 mensaje42[23] = 8'd32;  // SPACE
			 mensaje42[24] = 8'd32;  //	SPACE
			 mensaje42[25] = 8'd32;  // SPACE
			 mensaje42[26]  = 8'd32;  // SPACE
			 mensaje42[27]  = 8'd32;  // SPACE
			 mensaje42[28]  = 8'd32;  // SPACE
			 mensaje42[29]  = 8'd32;  // SPACE
			 mensaje42[30]  = 8'd32;  // SPACE
			 mensaje42[31]  = 8'd32;  // SPACE
			 mensaje42[32]  = 8'd32;  // SPACE
			 mensaje42[33]  = 8'd32;  // SPACE
			 mensaje42[34]  = 8'd32;  // SPACE
			 mensaje42[35]  = 8'd32;  // SPACE
			 mensaje42[36] = 8'd32;  // SPACE
			 mensaje42[37] = 8'd32;  // SPACE
			 mensaje42[38] = 8'd32;  // SPACE
			 mensaje42[39]  = 8'd32;  // SPACE
			 mensaje42[40]  = 8'd32;  // SPACE
			 mensaje42[41]  = 8'd32;  // SPACE
			 mensaje42[42]  = 8'd32;  // SPACE
			 mensaje42[43]  = 8'd32;  // SPACE
			 mensaje42[44]  = 8'd32;  // SPACE
			 mensaje42[45]  = 8'd32;  // SPACE
			 mensaje42[46]  = 8'd32;  // SPACE
			 mensaje42[47]  = 8'd32;  // SPACE
			 mensaje42[48]  = 8'd32;  // SPACE
			 mensaje42[49] = 8'd32;  // SPACE
			 mensaje42[50] = 8'd32;  // SPACE
			 mensaje42[51] = 8'd124;  // |
			 mensaje42[52] = MEMORYB[0];
			 mensaje42[53] = MEMORYB[1];
			 mensaje42[54] = MEMORYB[2];
			 mensaje42[55] = MEMORYB[3];
			 mensaje42[56] = MEMORYB[4];
			 mensaje42[57] = MEMORYB[5];
			 mensaje42[58] = MEMORYB[6];
			 mensaje42[59] = MEMORYB[7]; 
			 mensaje42[60]  = 8'd32;  // SPACE
			 mensaje42[61]  = 8'd124;  // |
			 mensaje42[62] = MEMORYH[0];
			 mensaje42[63] = MEMORYH[1]; 
			 mensaje42[64] = 8'd124;  // |
			 mensaje42[65]  = 8'd32;  // SPACE
			 mensaje42[66]  = 8'd32;  // SPACE
			 mensaje42[67]  = 8'd32;  // SPACE
			 mensaje42[68]  = 8'd32;  // SPACE
			 mensaje42[69]  = 8'd32;  // SPACE
			 mensaje42[70]  = 8'd124;  // |
			 mensaje42[71]  = 8'd32;  // SPACE
			 mensaje42[72]  = 8'd32;  // SPACE
			 mensaje42[73] = INSTRUCTIONMEM[0];
			 mensaje42[74] = INSTRUCTIONMEM[1];
			 mensaje42[75] = INSTRUCTIONMEM[2];
			 mensaje42[76] = INSTRUCTIONMEM[3];
			 mensaje42[77] = 8'd32;  // SPACE
			 mensaje42[78]  = 8'd124;  // |
			 mensaje42[79]  = 8'd32;  // SPACE
			 mensaje42[80] = INSTRUCTIONMEM[4];
			 mensaje42[81] = INSTRUCTIONMEM[5];
			 mensaje42[82] = INSTRUCTIONMEM[6];
			 mensaje42[83] = INSTRUCTIONMEM[7];  
			 mensaje42[84]  = 8'd32;  // SPACE
			 mensaje42[85]  = 8'd32;  // SPACE
			 mensaje42[86]  = 8'd124;  // |
			 mensaje42[87]  = 8'd32;  // SPACE
			 
			 mensaje43[0]  = 8'd32;  // SPACE
			 mensaje43[1]  = 8'd82; // R
			 mensaje43[2]  = 8'd85;  // U
			 mensaje43[3]  = 8'd87;  // W
			 mensaje43[4]  = 8'd82;  // R
			 mensaje43[5]  = 8'd61;  // =
			 mensaje43[6] = RUWR;
			 mensaje43[7]  = 8'd32;  // SPACE
			 mensaje43[8]  = 8'd32;  // SPACE
			 mensaje43[9]  = 8'd32;  // SPACE
			 mensaje43[10] = 8'd32;  // SPACE
			 mensaje43[11] = 8'd32;  // SPACE
			 mensaje43[12] = 8'd32;  // SPACE
			 mensaje43[13]  = 8'd32;  // SPACE
			 mensaje43[14]  = 8'd32;  // SPACE
			 mensaje43[15]  = 8'd32; // SPACE
			 mensaje43[16]  = 8'd32;  // SPACE
			 mensaje43[17]  = 8'd32;  // SPACE
			 mensaje43[18]  = 8'd32;  // SPACE
			 mensaje43[19]  = 8'd32;  // SPACE
			 mensaje43[20]  = 8'd32;  // SPACE
			 mensaje43[21]  = 8'd32;  // SPACE
			 mensaje43[22]  = 8'd32;  // SPACE
			 mensaje43[23] = 8'd32;  // SPACE
			 mensaje43[24] = 8'd32;  //	SPACE
			 mensaje43[25] = 8'd32;  // SPACE
			 mensaje43[26]  = 8'd32;  // SPACE
			 mensaje43[27]  = 8'd32;  // SPACE
			 mensaje43[28]  = 8'd32;  // SPACE
			 mensaje43[29]  = 8'd32;  // SPACE
			 mensaje43[30]  = 8'd32;  // SPACE
			 mensaje43[31]  = 8'd32;  // SPACE
			 mensaje43[32]  = 8'd32;  // SPACE
			 mensaje43[33]  = 8'd32;  // SPACE
			 mensaje43[34]  = 8'd32;  // SPACE
			 mensaje43[35]  = 8'd32;  // SPACE
			 mensaje43[36] = 8'd32;  // SPACE
			 mensaje43[37] = 8'd32;  // SPACE
			 mensaje43[38] = 8'd32;  // SPACE
			 mensaje43[39]  = 8'd32;  // SPACE
			 mensaje43[40]  = 8'd32;  // SPACE
			 mensaje43[41]  = 8'd32;  // SPACE
			 mensaje43[42]  = 8'd32;  // SPACE
			 mensaje43[43]  = 8'd32;  // SPACE
			 mensaje43[44]  = 8'd32;  // SPACE
			 mensaje43[45]  = 8'd32;  // SPACE
			 mensaje43[46]  = 8'd32;  // SPACE
			 mensaje43[47]  = 8'd32;  // SPACE
			 mensaje43[48]  = 8'd32;  // SPACE
			 mensaje43[49] = 8'd32;  // SPACE
			 mensaje43[50] = 8'd32;  // SPACE
			 mensaje43[51] = 8'd124;  // |
			 mensaje43[52]  = 8'd95;  // _
			 mensaje43[53]  = 8'd95;  // _
			 mensaje43[54]  = 8'd95;  // _
			 mensaje43[55]  = 8'd95;  // _
			 mensaje43[56]  = 8'd95;  // _
			 mensaje43[57]  = 8'd95;  // _
			 mensaje43[58]  = 8'd95;  // _
			 mensaje43[59]  = 8'd95;  // _
			 mensaje43[60]  = 8'd95;  // _
			 mensaje43[61]  = 8'd124;  // |
			 mensaje43[62] = 8'd95;  // _
			 mensaje43[63] = 8'd95;  // _
			 mensaje43[64] = 8'd124;  // |
			 mensaje43[65]  = 8'd32;  // SPACE
			 mensaje43[66]  = 8'd32;  // SPACE
			 mensaje43[67]  = 8'd32;  // SPACE
			 mensaje43[68]  = 8'd32;  // SPACE
			 mensaje43[69]  = 8'd32;  // SPACE
			 mensaje43[70]  = 8'd124;  // |
			 mensaje43[71]  = 8'd95;  // _
			 mensaje43[72]  = 8'd95;  // _
			 mensaje43[73]  = 8'd95;  // _
			 mensaje43[74]  = 8'd95;  // _
			 mensaje43[75] = 8'd95;  // _
			 mensaje43[76] = 8'd95;  // _
			 mensaje43[77] = 8'd95;  // _
			 mensaje43[78]  = 8'd124;  // |
			 mensaje43[79]  = 8'd95;  // _
			 mensaje43[80]  = 8'd95;  // _
			 mensaje43[81]  = 8'd95;  // _
			 mensaje43[82]  = 8'd95;  // _
			 mensaje43[83]  = 8'd95;  // _
			 mensaje43[84]  = 8'd95;  // _
			 mensaje43[85]  = 8'd95;  // _
			 mensaje43[86]  = 8'd124;  // |
			 mensaje43[87]  = 8'd32;  // SPACE

    end
end



// ----------------------------
// Character selection per row
// ----------------------------
always @(*) begin
    address_register    = 32'd0;
    address_instruction = 32'd0;
    address_memory      = 32'd0;
    ascii_code          = 8'd32; 

    case (ROW)
        6'd2:  ascii_code = mensaje1[char_col];
        6'd3:  ascii_code = mensaje2[char_col];
        6'd4:  ascii_code = mensaje3[char_col];
        6'd5:  ascii_code = mensaje4[char_col];
        6'd6:  ascii_code = mensaje5[char_col];
        6'd7:  ascii_code = mensaje6[char_col];
        6'd8:  ascii_code = mensaje7[char_col];
        6'd9:  ascii_code = mensaje8[char_col];
        6'd10: ascii_code = mensaje9[char_col];
        6'd11: ascii_code = mensaje10[char_col];
        6'd12: ascii_code = mensaje11[char_col];
        6'd13: ascii_code = mensaje12[char_col];
        6'd14: ascii_code = mensaje13[char_col];
        6'd15: ascii_code = mensaje14[char_col];
        6'd16: ascii_code = mensaje15[char_col];
        6'd17: ascii_code = mensaje16[char_col];
        6'd18: ascii_code = mensaje17[char_col];
        6'd19: ascii_code = mensaje18[char_col];
        6'd20: ascii_code = mensaje19[char_col];
        6'd21: ascii_code = mensaje20[char_col];
        6'd22: ascii_code = mensaje21[char_col];
        6'd23: ascii_code = mensaje22[char_col];
        6'd24: ascii_code = mensaje23[char_col];
        6'd25: ascii_code = mensaje24[char_col];
        6'd26: ascii_code = mensaje25[char_col];
        6'd27: ascii_code = mensaje26[char_col];
        6'd28: ascii_code = mensaje27[char_col];
        6'd29: ascii_code = mensaje28[char_col];
        6'd30: ascii_code = mensaje29[char_col];
        6'd31: ascii_code = mensaje30[char_col];
        6'd32: ascii_code = mensaje31[char_col];
        6'd33: ascii_code = mensaje32[char_col];
        6'd34: ascii_code = mensaje33[char_col];
        6'd35: ascii_code = mensaje34[char_col];
        6'd36: ascii_code = mensaje35[char_col];
        6'd37: ascii_code = mensaje36[char_col];
        6'd38: ascii_code = mensaje37[char_col];
        6'd39: ascii_code = mensaje38[char_col];
        6'd40: ascii_code = mensaje39[char_col];
        6'd41: ascii_code = mensaje40[char_col];
        6'd42: ascii_code = mensaje41[char_col];
        6'd43: ascii_code = mensaje42[char_col];
        6'd44: ascii_code = mensaje43[char_col];
        default: ascii_code = 8'd32;
    endcase

    if (ROW >= 4 && ROW <= 35) begin 
        address_register = ROW - 4;
    end
    if (ROW >= 4 && ROW <= 43) begin
        address_instruction = ROW - 4 + (40 * sw[3:0]);
        address_memory      = ROW - 4 + (40 * sw[8:4]);
    end
end

//======================================================
// VGA OUTPUT COLOR SECTION
//======================================================
always @(*) begin
    if (~videoOn)
        // If outside active video area → black screen
        {vga_red, vga_green, vga_blue} = 24'h000000;
    else if (inside_text && pixel_on)
        // If inside text area and pixel is part of character → white
        {vga_red, vga_green, vga_blue} = 24'hFFFFFF;
    else
        // Otherwise → black background
        {vga_red, vga_green, vga_blue} = 24'h000000;
end

endmodule



//======================================================
// Module: clock1280x800
// Description: Generates the VGA clock signal (83.5 MHz) 
//              from a 50 MHz input clock using a PLL.
//======================================================
module clock1280x800(
    input  clock50,
    input  reset,
    output vgaclk
);
    wire pll_reset_out;  // Reset output from the PLL

    vgaClock clk (
        .ref_clk_clk(clock50),           // Input clock (50 MHz)
        .ref_reset_reset(reset),         // Input reset
        .reset_source_reset(pll_reset_out), // PLL reset output status
        .vga_clk_clk(vgaclk)             // Output clock for VGA (83.5 MHz)
    );
endmodule


//======================================================
// Module: vga_controller_1280x800
// Description: Generates VGA synchronization signals and
//              active video timing for 1280x800 resolution.
//======================================================
module vga_controller_1280x800 (
    input  clk,         // 83.5 MHz clock (or close approximation)
    input  reset,
    output wire hsync,
    output wire vsync,
    output reg [10:0] hcount,  // Needs 11 bits (0–1439)
    output reg [9:0]  vcount,  // Needs 10 bits (0–830)
    output video_on
);

    // --------------------------
    // Timing Parameters (VESA Standard)
    // --------------------------
    // Horizontal Timings (Pixels)
    parameter H_VISIBLE = 1280;  // Visible area
    parameter H_FP      = 48;    // Front porch
    parameter H_SYNC    = 32;    // Sync pulse
    parameter H_BP      = 80;    // Back porch
    parameter H_TOTAL   = H_VISIBLE + H_FP + H_SYNC + H_BP; // 1440

    // Vertical Timings (Lines)
    parameter V_VISIBLE = 800;   // Visible area
    parameter V_FP      = 3;     // Front porch
    parameter V_SYNC    = 6;     // Sync pulse
    parameter V_BP      = 22;    // Back porch
    parameter V_TOTAL   = V_VISIBLE + V_FP + V_SYNC + V_BP; // 831

    // --------------------------
    // Counters and Sync Logic
    // --------------------------
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            hcount <= 0;
            vcount <= 0;
        end else begin
            // Horizontal counter
            if (hcount == H_TOTAL - 1) begin
                hcount <= 0;
                // Vertical counter
                if (vcount == V_TOTAL - 1)
                    vcount <= 0;
                else
                    vcount <= vcount + 1;
            end else begin
                hcount <= hcount + 1;
            end
        end
    end

    // --------------------------
    // Sync Signals (Active HIGH for 1280x800)
    // --------------------------
    assign hsync = (hcount >= H_VISIBLE + H_FP) && 
                   (hcount <  H_VISIBLE + H_FP + H_SYNC);

    assign vsync = (vcount >= V_VISIBLE + V_FP) && 
                   (vcount <  V_VISIBLE + V_FP + V_SYNC);

    // --------------------------
    // Video Active Signal
    // --------------------------
    assign video_on = (hcount < H_VISIBLE) && (vcount < V_VISIBLE);

endmodule


//======================================================
// Module: fontrom
// Description: ROM storage for font bitmaps (8x16 characters)
//======================================================
module fontrom (
    input  wire [11:0] addr,   // Address: (character * 16 + row)
    output reg  [7:0]  data
);
    // 128 characters * 16 rows = 2048 bytes
    reg [7:0] rom [0:2047];

    // Load ROM contents at startup (simulation or synthesis)
    initial begin
        $readmemh("font_rom.mem", rom);
    end

    always @(*) begin
        data = rom[addr];
    end
endmodule


//======================================================
// Module: font_renderer
// Description: Extracts a pixel from a font character bitmap
//======================================================
module font_renderer (
    input  wire        clk,
    input  wire [7:0]  ascii_code,   // ASCII code (0–127)
    input  wire [3:0]  row_in_char,  // 0–15
    input  wire [2:0]  col_in_char,  // 0–7
    output reg         pixel_on
);

    wire [11:0] rom_addr;
    wire [7:0]  rom_data;

    // ROM address: character * 16 + row
    assign rom_addr = {ascii_code, row_in_char};

    fontrom rom_inst (
        .addr(rom_addr),
        .data(rom_data)
    );

    // Extract the bit for the given column
    always @(posedge clk) begin
        pixel_on <= rom_data[7 - col_in_char];
    end
endmodule


//======================================================
// Module: translator
// Description: Converts a 4-bit number (0–15) into its ASCII
//              hexadecimal representation (0–9, A–F).
//======================================================
module translator (
    input  [3:0] number,
    output reg [7:0] ascii
);
    always @(*) begin
        if (number < 4'd10)
            ascii = number + 7'd48; // '0'–'9'
        else
            ascii = number + 7'd55; // 'A'–'F'
    end
endmodule

		