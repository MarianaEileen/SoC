module data_memory(
	input clk, 
	input mem_read,
	input mem_write,
	input [31:0] addr,
	input [31:0] write_data,
	output [31:0] read_data
);

reg [31:0] ram [0:31];

// leer cuando mem_read este activo
assign read_data = (mem_read) ? ram[addr >> 2] : 32'b0;

always @(posedge clk) 
	begin
		if (mem_write) 
			// guarda en la posicion dividida entre 4
			ram[addr >> 2] <= write_data;
	end
endmodule