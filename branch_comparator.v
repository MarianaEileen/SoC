module branch_comparator(
	input [31:0] data1, 
	input [31:0] data2,
	output eq, 
	output neq
);

// checar condiciones para los branches
assign eq = (data1 == data2);
assign neq = (data1 != data2);
endmodule