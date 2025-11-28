module data_memory(
    input clk,
    input [31:0] Address,
    input [31:0] Data,
    input DMWR,
    input [2:0] DMCtrl,
    output reg [31:0] DataOut,
    input [31:0] address_Data_show,
    output [7:0] Data_show
);

reg [7:0] memory [0:99];

initial begin
    $readmemb("program_data.bin", memory);
end

// Escritura sincronizada
always @(posedge clk) begin
    if (DMWR) begin
        case (DMCtrl)
            3'b000: memory[Address] <= Data[7:0];
            3'b001: begin
                memory[Address]   <= Data[7:0];
                memory[Address+1] <= Data[15:8];
            end
            3'b010: begin
                memory[Address]   <= Data[7:0];
                memory[Address+1] <= Data[15:8];
                memory[Address+2] <= Data[23:16];
                memory[Address+3] <= Data[31:24];
            end
        endcase
    end
end

// Lectura combinacional
always @(*) begin
    case (DMCtrl)
        3'b000: DataOut = {{24{memory[Address][7]}}, memory[Address]};
        3'b001: DataOut = {{16{memory[Address+1][7]}}, memory[Address+1], memory[Address]};
        3'b010: DataOut = {memory[Address+3], memory[Address+2], memory[Address+1], memory[Address]};
        3'b011: DataOut = {24'd0, memory[Address]}; // unsigned byte
        3'b100: DataOut = {16'd0, memory[Address+1], memory[Address]}; // unsigned halfword
        default: DataOut = 32'd0;
    endcase
end

assign Data_show = memory[address_Data_show];

endmodule
