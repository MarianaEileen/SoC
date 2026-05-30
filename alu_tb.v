`timescale 1ns / 1ps

module alu_tb();

    // Señales del testbench
    reg [31:0] t_a;
    reg [31:0] t_b;
    reg [2:0] t_alu_control;
    wire [31:0] t_result;
    wire t_zero;

    // Instancia de la ALU bajo prueba (UUT)
    alu uut (
        .a(t_a),
        .b(t_b),
        .alu_control(t_alu_control),
        .result(t_result),
        .zero(t_zero)
    );

    initial begin
        // Monitor para imprimir los resultados en consola automáticamente
        $monitor("Tiempo=%0dns | Control=%b | A=%d, B=%d | Resultado=%d (Zero=%b)", 
                 $time, t_alu_control, t_a, t_b, t_result, t_zero);

        // --- CASO 1: SUMA (3'b000) ---
        t_a = 32'd15; t_b = 32'd10; t_alu_control = 3'b000;
        #10;

        // --- CASO 2: RESTA (3'b001) ---
        t_a = 32'd25; t_b = 32'd10; t_alu_control = 3'b001;
        #10;

        // --- CASO 3: RESTA QUE DA CERO (Para probar la bandera Zero) ---
        t_a = 32'd42; t_b = 32'd42; t_alu_control = 3'b001;
        #10;

        // --- CASO 4: OPERACIÓN AND (3'b010) ---
        t_a = 32'b1010; t_b = 32'b1100; t_alu_control = 3'b010; // Debería dar 32'b1000 (8 decimal)
        #10;

        // --- CASO 5: OPERACIÓN OR (3'b011) ---
        t_a = 32'b1010; t_b = 32'b1100; t_alu_control = 3'b011; // Debería dar 32'b1110 (14 decimal)
        #10;

        // --- CASO 6: SHIFT LEFT LOGICAL (3'b101) ---
        t_a = 32'd1; t_b = 32'd4; t_alu_control = 3'b101; // Desplaza el '1' cuatro veces -> 16 decimal
        #10;

        // Fin de la simulación
        $finish;
    end

endmodule