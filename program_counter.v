module program_counter(
	input clk,
	input rst,
	input [31:0] pc_in,
	output reg [31:0] pc_out
);

// se modifica con el clock y el reset
always @(posedge clk or posedge rst)
	begin
		if (rst)
			// reinicia a cero
			pc_out <= 32'b0;
		else
			// actualiza
			pc_out <= pc_in;
	end
endmodule