module alu(
	input [31:0] a, 
	input [31:0] b,
	input [2:0] alu_control,
	output reg [31:0] result,
	output zero
);

// zero se activa si result es 0
assign zero = (result == 32'b0);

always @(*) 
	begin
		case (alu_control)
			3'b000: result = a +b; // suma
			3'b001: result = a-b; // resta
			3'b010: result = a&b; // and
			3'b011: result = a|b; // or
			3'b101: result = a<<b[4:0]; // shift
			default: result = 32'b0; // 0
		endcase
	end
endmodule