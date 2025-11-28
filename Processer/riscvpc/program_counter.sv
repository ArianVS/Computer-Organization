module program_counter(
    output [31:0] PC,
    input [31:0] PCin,
    input clk,
    input rst_n,
	 input Break
);

    reg [31:0] pc_reg;
	 
always @(posedge clk or negedge rst_n) begin
			if (!rst_n)
				pc_reg <= 32'b0; // Reiniciar a 0
			else begin
            if (Break) begin
                pc_reg <= pc_reg; // Si hay Break, MANTENER valor (Congelar)
            end else begin
                pc_reg <= PCin;   // Si no, ACTUALIZAR valor
            end
        end
		end


    assign PC = pc_reg; // Salida del PC

endmodule