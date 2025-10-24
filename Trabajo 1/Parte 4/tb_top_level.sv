`timescale 1ns/1ps

module tb_top_level;

    // señales de prueba
    reg [9:0] SW;
    wire [9:0] LED;
    wire [6:0] HEX0, HEX1, HEX2;

    // Instancia del DUT (Device Under Test)
    top_level dut (
        .SW(SW),
        .LED(LED),
        .HEX0(HEX0),
        .HEX1(HEX1),
        .HEX2(HEX2)
    );

    initial begin
        // prueba 1: valor positivo
        SW = 10'b0000001010; // 10 decimal
        #10;

        // prueba 2: valor grande
        SW = 10'b1111111111; // 1023 decimal
        #10;

        // prueba 3: valor con bit de signo en 1 (negativo en complemento a 2)
        SW = 10'b1000000000; // -512
        #10;

        $stop;
		end
endmodule