module instruction_memory(
	input [31:0] Address,
	output [31:0] Instruction
);

reg [31:0] instructions [99:0];

initial begin

$readmemb("02-assembler/program.bin", instructions);

end

assign Instruction = instructions[Address/4];

endmodule