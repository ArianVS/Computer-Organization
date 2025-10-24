module immediate_generator(
	input [24:0] imm_range,
	input [2:0] ImmSrc,
	output [31:0] imm
	);
	
	always @(*) begin
  case (ImmSrc)
		3'b000: imm = {{20{imm_range[24]}},imm_range[24:13]};
		3'b001: imm = {{20{imm_range[24]}},imm_range[24:18],imm_range[4:0]};
    	3'b010: imm = {{19{imm_range[24]}},imm_range[24], imm_range[0], imm_range[23:18],imm_range[4:1], 1'b0};
    	3'b011: imm = 32'd0;
		3'b100: imm = 32'd0;
		3'b101: imm = {20'b0,imm_range[24:13]};
		3'b110: imm = {19'b0,imm_range[24], imm_range[0], imm_range[23:18],imm_range[4:1], 1'b0};
	endcase
end
	
endmodule