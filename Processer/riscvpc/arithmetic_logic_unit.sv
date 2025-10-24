module arithmetic_logic_unit(
	input [31:0] A,
	input [31:0] B,
	input [3:0] OP,
	output [31:0] Res
	);
	
always @(*) begin
  case (OP)
		4'b0000: Res = ($signed(A) + $signed(B));
		4'b0001: Res = (A << B[4:0]);
    	4'b0010: Res = ($signed(A) < $signed(B));
    	4'b0011: Res = (A < B);
		4'b0100: Res = (A ^ B);
		4'b0101: Res = (A >> B[4:0]);
		4'b0110: Res = (A | B);
		4'b0111: Res = (A & B);
		4'b1000: Res = ($signed(A) - $signed(B));
		4'b1101: Res = (A >>> B[4:0]);
	endcase
end
	
endmodule