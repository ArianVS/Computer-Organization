// --- Testbench para el top_level del procesador ---
module top_level_tb;

    // 1. Genera las señales para las entradas del top_level
    logic        clk;
    logic        rst_n;
    logic [9:0]  sw;
    logic        clock; // Tu top_level tiene 'clock' y 'clk', usaré 'clk'

    // 2. Captura las salidas del top_level
    wire [6:0] display1, display2, display3, display4, display5, display6;
    wire [7:0] leds;
    // (Omitimos las salidas VGA ya que no son fáciles de verificar aquí)

    // 3. Instancia tu procesador (El "Device Under Test" o DUT)
    // Asegúrate que los puertos coinciden
    top_level dut (
        .clock(clk), // Asumo que este es el principal
        .clk(clk),
        .rst_n(rst_n),
        .sw(sw),
        .display1(display1),
        .display2(display2),
        .display3(display3),
        .display4(display4),
        .display5(display5),
        .display6(display6),
        .leds(leds)
        // (Dejamos las VGA desconectadas a propósito)
    );

    // 4. Generador de Reloj (Clock)
    // Genera un pulso de reloj cada 10 unidades de tiempo
    // (ej. 5ns alto, 5ns bajo)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // 5. Secuencia de Prueba
    initial begin
        // Reset
        rst_n = 1'b0; // Activa el reset (activo bajo)
        sw = 10'b0;
        #20;          // Espera 20 unidades de tiempo
        rst_n = 1'b1; // Libera el reset

        // Deja que el procesador corra por un tiempo
        // (5 instrucciones * 1 ciclo/instrucción * 10ns/ciclo = 50ns)
        #100;
        
        // Puedes agregar "asserts" o $display para verificar valores
        
        // Termina la simulación
        $finish;
    end

endmodule