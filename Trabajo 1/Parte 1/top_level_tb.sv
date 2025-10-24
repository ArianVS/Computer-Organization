`timescale 1ns/1ps

module top_level_tb;
    reg [9:0] switch;
    wire [9:0] led_salida;

    top_level u0 (
        .led_salida(led_salida),
        .switch(switch)
    );

    initial begin

        // Probar todos los valores posibles de SW
        switch = 10'b0000000000; #10;
        switch = 10'b0000000001; #10;
		  switch = 10'b0100010100; #10;
		  switch = 10'b1001000101; #10;
		  switch = 10'b0110110110; #10;
		  switch = 10'b0101010101; #10;
		  switch = 10'b1010101010; #10;
		  switch = 10'b1111111111; #10;

        $stop; // detener simulación
    end
endmodule