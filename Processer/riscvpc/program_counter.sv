module program_counter(
    output [31:0] PC,
    input [31:0] PCin,
    input clk,
    input rst_n
);

    reg [31:0] pc_reg;

    always @(posedge clk) begin
        if (!rst_n)
            pc_reg <= 32'b0; // Reiniciar a 0
        else
            pc_reg <= PCin; // Actualizar con la entrada
    end

    assign PC = pc_reg; // Salida del PC

endmodule