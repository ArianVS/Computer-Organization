module Hexa_tb;
    wire [6:0] segmentos1;
	 wire [6:0] segmentos2;
	 wire [6:0] segmentos3;
	 wire [3:0] led1;
	 wire [3:0] led2;
	 wire [1:0] led3;
    reg [9:0] switch;  

    Hexa u0 (
        .segmentos1(segmentos1),
		  .segmentos2(segmentos2),
		  .segmentos3(segmentos3),
		  .led1(led1),
		  .led2(led2),
		  .led3(led3),
		  .switch(switch)
    );

    initial begin

        // Probar todos los valores posibles de SW
        switch[3:0] = 4'b0000; #10;
        switch[3:0] = 4'b0001; #10;
		  switch[3:0] = 4'b0010; #10;
        switch[3:0] = 4'b0011; #10;
		  switch[3:0] = 4'b0100; #10;
        switch[3:0] = 4'b0101; #10;
		  switch[3:0] = 4'b0110; #10;
        switch[3:0] = 4'b0111; #10;
		  switch[3:0] = 4'b1000; #10;
        switch[3:0] = 4'b1001; #10;
		  switch[3:0] = 4'b1010; #10;
        switch[3:0] = 4'b1011; #10;
		  switch[3:0] = 4'b1100; #10;
        switch[3:0] = 4'b1101; #10;
		  switch[3:0] = 4'b1110; #10;
        switch[3:0] = 4'b1111; #10;
		  
		  switch[7:4] = 4'b0000; #10;
        switch[7:4] = 4'b0001; #10;
		  switch[7:4] = 4'b0010; #10;
        switch[7:4] = 4'b0011; #10;
		  switch[7:4] = 4'b0100; #10;
        switch[7:4] = 4'b0101; #10;
		  switch[7:4] = 4'b0110; #10;
        switch[7:4] = 4'b0111; #10;
		  switch[7:4] = 4'b1000; #10;
        switch[7:4] = 4'b1001; #10;
		  switch[7:4] = 4'b1010; #10;
        switch[7:4] = 4'b1011; #10;
		  switch[7:4] = 4'b1100; #10;
        switch[7:4] = 4'b1101; #10;
		  switch[7:4] = 4'b1110; #10;
        switch[7:4] = 4'b1111; #10;
		  
		  switch[9:8] = 2'b00; #10;
        switch[9:8] = 2'b01; #10;
		  switch[9:8] = 2'b10; #10;
        switch[9:8] = 2'b11; #10;
		  
        $stop; // detener simulación
    end
endmodule