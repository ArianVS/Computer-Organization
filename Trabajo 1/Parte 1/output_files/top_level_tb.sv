`timescale 1ns/1ps

module top_level_tb;
    reg [9:0] led_salida;
    wire [9:0] switch;

    top_level u0 (
        .led_salida(led_salida),
        .switch(switch)
    );

    initial begin

        // Probar todos los valores posibles de SW
        led_salida = 10'b0000000000; #10;
        led_salida = 10'b0000000001; #10;
		  led_salida = 10'b0100010100; #10;
		  led_salida = 10'b1001000101; #10;
		  led_salida = 10'b0110110110; #10;
		  led_salida = 10'b0101010101; #10;
		  led_salida = 10'b1010101010; #10;
		  led_salida = 10'b1111111111; #10;

        $finish; // detener simulación
    end
endmodule

