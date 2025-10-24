module data_memory(
	input [31:0] Address,
	input [31:0] Data,
	input DMWR,
	input [2:0] DMCtrl,
	output [31:0] DataOut
);

reg [7:0] memory [99:0];

initial begin

$readmemb("02-assembler/program_data.bin", memory);

end
	
	always @(*) begin
		if (DMWR) begin
			case(DMCtrl)
			3'b000: memory[Address] <= Data[7:0];
			3'b001: {memory[Address + 2'd1],memory[Address]} <= Data[15:0];
			3'b010: {memory[Address + 2'd3],memory[Address + 2'd2],memory[Address + 2'd1],memory[Address]} <= Data;
			endcase
		end
		else begin
			case(DMCtrl)
			3'b000: DataOut <= {{24{memory[Address][7]}},memory[Address]};
			3'b001: DataOut <= {{16{memory[Address + 2'd1][7]}},memory[Address + 2'd1],memory[Address]};
			3'b010: DataOut <= {memory[Address + 2'd3],memory[Address + 2'd2],memory[Address + 2'd1],memory[Address]};
			3'b011: DataOut <= {24'd0,memory[Address]};
			3'b100: DataOut <= {16'd0,memory[Address + 2'd1],memory[Address]};
			endcase
		end
	end

endmodule