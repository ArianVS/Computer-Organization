module top_level (
    output [9:0] led_salida,  
    input [9:0] switch
);

assign led_salida = switch;

endmodule