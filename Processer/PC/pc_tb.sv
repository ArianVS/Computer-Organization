`timescale 1ns / 1ps

module pc_tb;
    
    // Señales para conectar al DUT (Device Under Test)
    wire [31:0] PC;    // ✓ PC es output del módulo, debe ser wire
    reg clk;           // ✓ clk lo controla el testbench, debe ser reg  
    reg rst;           // ✓ rst lo controla el testbench, debe ser reg
    
    // Instanciar el Program Counter
    program_counter u0 (
        .PC(PC),
        .clk(clk),
        .rst(rst)
    );
    
    // ✓ Clock en su propio bloque inicial
    initial begin
        clk = 1'b0;
        forever #10 clk = ~clk;  // Toggle cada 10ns = período de 20ns
    end
    
    // ✓ Secuencia de prueba en bloque separado
    initial begin
        
        // Secuencia de reset
        rst = 1'b1;        // Activar reset
        #40;            // Esperar 2 ciclos de reloj
        rst = 1'b0;        // Liberar reset
		  #200;     

        $finish;        // ✓ Terminar simulación
    end
	 
endmodule