module mux(
	input [31:0] d0,
	input [31:0] d1,
	input sel,
	output reg [31:0] out
);

// checa las entradas del sel
always @(*)
	case (sel)
		1'b0: out = d0; // si es 0 copia d0
		1'b1: out = d1; // si es 1 copia d1
		default: out = 32'b0; // 0
	endcase
endmodule