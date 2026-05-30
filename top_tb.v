`timescale 1ns / 1ps

module top_tb();

    // Señales del Testbench
    reg clk;
    reg rst;
    wire [31:0] debug_pc;
    wire [31:0] debug_alu_result;

    // Instancia del procesador completo (TOP)
    top uut (
        .clk(clk),
        .rst(rst),
        .debug_pc(debug_pc),
        .debug_alu_result(debug_alu_result)
    );

    // Generador de Reloj (Cambia de estado cada 10ns -> Periodo de 20ns)
    always begin
        #10 clk = ~clk;
    end

    // Estímulos iniciales
    initial begin
        // Inicializar señales
        clk = 0;
        rst = 1; // Activamos el reset para limpiar el procesador

        // Esperamos 20 nanosegundos y quitamos el reset
        #20;
        rst = 0;

        // Dejamos correr la simulación por 500ns para que ejecute el programa
        #500;
        
        // Detener la simulación
        $stop;
    end

endmodule