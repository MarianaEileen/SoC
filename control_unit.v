module control_unit(
	input [6:0] opcode,
	output reg reg_write, 
	output reg mem_to_reg, 
	output reg mem_read, 
	output reg mem_write, 
	output reg alu_src, 
	output reg branch,
	output reg [1:0] alu_op
);

always @(*) 
	begin
		// limpiar las señales
		{reg_write, mem_to_reg, mem_read, mem_write, alu_src, branch} = 6'b000000;
		alu_op = 2'b00;
		case (opcode)
			7'b0110011: // R Type
				begin 
					reg_write = 1'b1; 
					alu_op = 2'b10; 
				end 
			7'b0010011: // I Type ALU
				begin 
					reg_write = 1'b1; 
					alu_src = 1'b1; 
					alu_op = 2'b10; 
				end 
			7'b0000011: // lw
				begin 
					reg_write = 1'b1; 
					mem_to_reg = 1'b1; 
					mem_read = 1'b1; 
					alu_src = 1'b1; 
				end 
			7'b0100011: // sw
				begin 
					mem_write = 1'b1; 
					alu_src = 1'b1; 
				end 
			7'b1100011: // beq y bne
				begin 
					branch = 1'b1; 
					alu_op = 2'b01; 
				end
			default: 
				begin
					{reg_write, mem_to_reg, mem_read, mem_write, alu_src, branch} = 6'b000000;
					alu_op = 2'b00;
				end
		endcase
	end
endmodule