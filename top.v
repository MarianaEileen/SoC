module top(
    input clk,
    input rst,
    output [31:0] debug_pc,
    output [31:0] debug_alu_result
);

    wire [31:0] pc_in, pc_out, pc_mas_4, pc_salto;
    wire [31:0] instr;
    wire [31:0] write_data_reg, read_data1, read_data2;
    wire [31:0] imm;
    wire [31:0] src_b_alu, alu_result;
    wire [31:0] read_data_mem;
    wire [2:0] alu_ctrl;
    wire reg_write, mem_to_reg, mem_read, mem_write, alu_src, branch;
    wire [1:0] alu_op;
    wire eq, neq, tomar_salto;

    program_counter PC (
        .clk(clk), .rst(rst), .pc_in(pc_in), .pc_out(pc_out)
    );

    adder SUM_PC4 (
        .a(pc_out), .b(32'd4), .sum(pc_mas_4)
    );

    adder SUM_SALTO (
        .a(pc_out), .b(imm), .sum(pc_salto)
    );

    // Condición segura: Solo salta si la Control Unit activa branch Y el comparador dice que son iguales
    assign tomar_salto = (branch === 1'b1) ? eq : 1'b0;
    assign pc_in = (branch && tomar_salto) ? pc_salto : pc_mas_4;

    instruction_memory IMEM (
        .addr(pc_out), .instruction(instr)
    );

    control_unit CU (
        .opcode(instr[6:0]), .reg_write(reg_write), .mem_to_reg(mem_to_reg),
        .mem_read(mem_read), .mem_write(mem_write), .alu_src(alu_src),
        .branch(branch), .alu_op(alu_op)
    );

    alu_control AC (
        .alu_op(alu_op), .funct3(instr[14:12]), .funct7_b5(instr[30]), .alu_ctrl(alu_ctrl)
    );

    assign write_data_reg = (mem_to_reg) ? read_data_mem : alu_result;

    register_file RF (
        .clk(clk), .reg_write(reg_write), .rs1(instr[19:15]), .rs2(instr[24:20]),
        .rd(instr[11:7]), .write_data(write_data_reg), .read_data1(read_data1), .read_data2(read_data2)
    );

    immediate_generator IG (
        .data(instr), .imm(imm)
    );

    branch_comparator BC (
        .data1(read_data1), .data2(read_data2), .eq(eq), .neq(neq)
    );

    assign src_b_alu = (alu_src) ? imm : read_data2;

    alu ALU_CORE (
        .a(read_data1), .b(src_b_alu), .alu_control(alu_ctrl), .result(alu_result), .zero()
    );

    data_memory DMEM (
        .clk(clk), .mem_read(mem_read), .mem_write(mem_write),
        .addr(alu_result), .write_data(read_data2), .read_data(read_data_mem)
    );

    assign debug_pc = pc_out;
    assign debug_alu_result = alu_result;

endmodule