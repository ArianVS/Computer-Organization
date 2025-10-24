`timescale 1ns/1ps

module display_tb;
    reg [3:0] switch;
    wire [6:0] segmentos;

    display u0 (
        .segmentos(segmentos),
        .switch(switch)
    );

    initial begin

        // Probar todos los valores posibles de SW
        switch = 4'b0000; #10;
        switch = 4'b0001; #10;
		  switch = 4'b0010; #10;
        switch = 4'b0011; #10;
		  switch = 4'b0100; #10;
        switch = 4'b0101; #10;
		  switch = 4'b0110; #10;
        switch = 4'b0111; #10;
		  switch = 4'b1000; #10;
        switch = 4'b1001; #10;
		  switch = 4'b1010; #10;
        switch = 4'b1011; #10;
		  switch = 4'b1100; #10;
        switch = 4'b1101; #10;
		  switch = 4'b1110; #10;
        switch = 4'b1111; #10;

        $stop; // detener simulación
    end
endmodule