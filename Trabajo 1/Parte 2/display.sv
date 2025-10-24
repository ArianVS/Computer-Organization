module display (
    output [6:0] segmentos,  
    input [3:0] switch
);

assign segmentos = (switch == 4'b0000) ? 7'b1000000 : //0
						 (switch == 4'b0001) ? 7'b1111001 : //1
						 (switch == 4'b0010) ? 7'b0100100 : //2
						 (switch == 4'b0011) ? 7'b0110000 : //3
						 (switch == 4'b0100) ? 7'b0011001 : //4
						 (switch == 4'b0101) ? 7'b0010010 : //5
						 (switch == 4'b0110) ? 7'b0000010 : //6
						 (switch == 4'b0111) ? 7'b1111000 : //7
						 (switch == 4'b1000) ? 7'b0000000 : //8
						 (switch == 4'b1001) ? 7'b0010000 : //9
						 (switch == 4'b1010) ? 7'b0001000 : //A
						 (switch == 4'b1011) ? 7'b0000011 : //b
						 (switch == 4'b1100) ? 7'b1000110 : //C
						 (switch == 4'b1101) ? 7'b0100001 : //d
						 (switch == 4'b1110) ? 7'b0000110 : //E
						 (switch == 4'b1111) ? 7'b0001110 : //F
													  7'b1111111 ; //Apagado

endmodule