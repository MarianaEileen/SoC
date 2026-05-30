module instruction_memory(
	input [31:0] addr,
	output [31:0] instruction
);
// memoria
reg [31:0] rom [0:31];
integer i;

// prueba cargando al iniciar la simulacion
initial
	begin
	for (i = 0; i < 32; i = i + 1)
		begin
			rom[i] = 32'h00000013;
      end
	
		rom[0] = 32'h00200513; // Instrucción 1 (PC = 0)
		rom[1] = 32'h00500593; // Instrucción 2 (PC = 4)
		rom[2] = 32'h00b50633; // Instrucción 3 (PC = 8)
		rom[3] = 32'h00000013; // Instrucción 4 (PC = 12)
	end

// para cargar de 4 en 4	
assign instruction = rom[addr >> 2]; 
endmodule