module top_level_tb;
    wire [6:0] segmentos1;
	 wire [6:0] segmentos2;
	 wire [6:0] segmentos3;
	 wire [6:0] segmentos4;
	 wire [6:0] segmentos5;
	 wire [6:0] segmentos6;
	 wire [9:0] led;
	 reg boton;
    reg [9:0] switch; 

    top_level u0 (
        .segmentos1(segmentos1),
		  .segmentos2(segmentos2),
		  .segmentos3(segmentos3),
		  .segmentos4(segmentos4),
		  .segmentos5(segmentos5),
		  .segmentos6(segmentos6),
		  .led(led),
		  .boton(boton),
		  .switch(switch)
    );

    initial begin
			
		  boton = 1'b0; #10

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
		  
		  boton = 1'b1; #10
		  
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
		  
		  switch = 10'b0000000001; #10;
		  
        $stop; // detener simulación
    end
endmodule