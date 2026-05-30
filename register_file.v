module register_file(
	input clk,
	input reg_write,
	input [4:0] rs1,
	input [4:0] rs2,
	input [4:0] rd,
	input [31:0] write_data,
	output reg [31:0] read_data1,
	output reg [31:0] read_data2
);

reg [31:0] registers [0:31];

// x0 retorna 0
always @(*)
	if (rs1 == 5'b0)
		read_data1 = 32'b0;
	else
		read_data1 = registers[rs1];
		
// x0 retorna 0
always @(*)
	if (rs2 == 5'b0)
		read_data2 = 32'b0;
	else
		read_data2 = registers[rs2];

// bloquea el write si rd es x0
always @(posedge clk)
	if (reg_write)
		if (rd != 5'b0) 
			registers[rd] <= write_data;
endmodule