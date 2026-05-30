module immediate_generator(
	input [31:0] data,
	output reg [31:0] imm
);

// lee el opcode
always @(*) 
	case (data[6:2])
		// I Type (lw)
		5'b00000: imm = {{20{data[31]}}, data[31:20]};
		// I Type (ALU inmediato)
		5'b00100: imm = {{20{data[31]}}, data[31:20]};
		// S Type (sw)
		5'b01000: imm = {{20{data[31]}}, data[31:25], data[11:7]};
		// B Type (beq)
		5'b11000: imm = {{19{data[31]}}, data[31], data[7], data[30:25], data[11:8], 1'b0};
		// Jal
		5'b11011: imm = {{12{data[31]}}, data[19:12], data[20], data[30:21], 1'b0};
		default:  imm = 32'b0;
	endcase
endmodule