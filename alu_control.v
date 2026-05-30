module alu_control(
	input [1:0] alu_op,
	input [2:0] funct3,
	input funct7_b5, 
	output reg [2:0] alu_ctrl
);

always @(*) 
	begin
		case (alu_op)
            // I Type 
			2'b00: alu_ctrl = 3'b000; 
            // B Type
			2'b01: alu_ctrl = 3'b001; 
            // R Type
			2'b10: 
				begin 
					case (funct3)
						3'b000:
							begin
								if (funct7_b5) 
									alu_ctrl = 3'b001; // resta
								else 
									alu_ctrl = 3'b000; // suma
							end
						3'b111:  alu_ctrl = 3'b010; // and
						3'b110:  alu_ctrl = 3'b011; // or
						3'b001:  alu_ctrl = 3'b101; // shift
						default: alu_ctrl = 3'b000; 
					endcase
				end
			default: alu_ctrl = 3'b000;
		endcase
	end
endmodule