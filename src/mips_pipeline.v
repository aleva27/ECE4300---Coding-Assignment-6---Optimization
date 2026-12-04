// mips_pipeline.v - This module connects all the stages of our Pipeline, along with the forwarding_unit for optimization (Top Module).
`timescale 1ns / 1ps

module mips_pipeline(
    input wire clk,
    input wire rst
);

    // IF/ID signals
    wire [31:0] if_id_instr;
    wire [31:0] if_id_npc;

    // ID/EX signals
    wire [1:0]  id_ex_wb;
    wire [2:0]  id_ex_mem;
    wire [3:0]  id_ex_ex;

    wire [31:0] id_ex_npc;
    wire [31:0] id_ex_readdat1;
    wire [31:0] id_ex_readdat2;
    wire [31:0] id_ex_sign_ext;

    wire [4:0] id_ex_instr_2521;
    wire [4:0] id_ex_instr_2016;
    wire [4:0] id_ex_instr_1511;

    // EX/MEM signals
    wire [1:0]  ex_mem_wb;
    wire [2:0]  ex_mem_m;

    wire [31:0] ex_mem_branch_target;
    wire        ex_mem_zero;
    wire [31:0] ex_mem_alu_result;
    wire [31:0] ex_mem_rdata2;
    wire [4:0]  ex_mem_write_reg;

    // MEM/WB signals
    wire        mem_pcsrc;
    wire        mem_wb_regwrite;
    wire        mem_wb_memtoreg;

    wire [31:0] mem_wb_read_data;
    wire [31:0] mem_wb_alu_result;
    wire [4:0]  mem_wb_write_reg;

    // Writeback value
    wire [31:0] wb_write_data;

    // Forwarding control signals
    wire [1:0] forward_a;
    wire [1:0] forward_b;

    // Forwarded ALU input values
    wire [31:0] forwarded_rdata1;
    wire [31:0] forwarded_rdata2;

    // Fetch Stage
    fetch IF_stage (
        .clk(clk),
        .rst(rst),
        .mem_pc_src(mem_pcsrc),
        .mem_npc(ex_mem_branch_target),
        .if_id_instr(if_id_instr),
        .if_id_npc(if_id_npc)
    );

    // Decode Stage
    decode ID_stage (
        .clk(clk),
        .rst(rst),
        .wb_reg_write(mem_wb_regwrite),
        .wb_write_reg_location(mem_wb_write_reg),
        .mem_wb_write_data(wb_write_data),

        .if_id_instr(if_id_instr),
        .if_id_npc(if_id_npc),

        .id_ex_wb(id_ex_wb),
        .id_ex_mem(id_ex_mem),
        .id_ex_execute(id_ex_ex),
        .id_ex_npc(id_ex_npc),
        .id_ex_readdat1(id_ex_readdat1),
        .id_ex_readdat2(id_ex_readdat2),
        .id_ex_sign_ext(id_ex_sign_ext),

        .id_ex_instr_bits_25_21(id_ex_instr_2521),
        .id_ex_instr_bits_20_16(id_ex_instr_2016),
        .id_ex_instr_bits_15_11(id_ex_instr_1511)
    );

    // Forwarding Control Unit
    forwarding_unit forwarding0 (
        .id_ex_rs(id_ex_instr_2521),
        .id_ex_rt(id_ex_instr_2016),

        .ex_mem_regwrite(ex_mem_wb[1]),
        .ex_mem_memread(ex_mem_m[1]),
        .ex_mem_write_reg(ex_mem_write_reg),

        .mem_wb_regwrite(mem_wb_regwrite),
        .mem_wb_write_reg(mem_wb_write_reg),

        .forward_a(forward_a),
        .forward_b(forward_b)
    );

    // Forwarding Mux for ALU input A (rs)
    forwarding_mux forwarding_mux_a (
        .select(forward_a),
        .register_value(id_ex_readdat1),
        .ex_mem_value(ex_mem_alu_result),
        .mem_wb_value(wb_write_data),
        .mux_out(forwarded_rdata1)
    );

    // Forwarding Mux for ALU input B (rt)
    forwarding_mux forwarding_mux_b (
        .select(forward_b),
        .register_value(id_ex_readdat2),
        .ex_mem_value(ex_mem_alu_result),
        .mem_wb_value(wb_write_data),
        .mux_out(forwarded_rdata2)
    );

    // Execute Stage
    execute EX_stage (
        .clk(clk),
        .ctlwb_in(id_ex_wb),
        .ctlm_in(id_ex_mem),

        .regdst(id_ex_ex[3]),
        .alu_op(id_ex_ex[2:1]),
        .alusrc(id_ex_ex[0]),

        .funct(id_ex_sign_ext[5:0]),
        .npc(id_ex_npc),

        .rdata1(forwarded_rdata1),
        .rdata2(forwarded_rdata2),

        .s_extend(id_ex_sign_ext),
        .instr_2016(id_ex_instr_2016),
        .instr_1511(id_ex_instr_1511),

        .ctlwb_out(ex_mem_wb),
        .ctlm_out(ex_mem_m),
        .adder_out(ex_mem_branch_target),
        .zero(ex_mem_zero),
        .alu_result_out(ex_mem_alu_result),
        .rdata2_out(ex_mem_rdata2),
        .muxout_out(ex_mem_write_reg)
    );

    // Memory Stage
    memory MEM_stage (
        .clk(clk),
        .wb_ctlout(ex_mem_wb),

        .branch(ex_mem_m[2]),
        .memread(ex_mem_m[1]),
        .memwrite(ex_mem_m[0]),

        .zero(ex_mem_zero),
        .alu_result(ex_mem_alu_result),
        .rdata2out(ex_mem_rdata2),
        .five_bit_muxout(ex_mem_write_reg),

        .MEM_PCSrc(mem_pcsrc),
        .MEM_WB_regwrite(mem_wb_regwrite),
        .MEM_WB_memtoreg(mem_wb_memtoreg),
        .read_data(mem_wb_read_data),
        .mem_alu_result(mem_wb_alu_result),
        .mem_write_reg(mem_wb_write_reg)
    );

    // Writeback Stage
    writeback WB_stage (
        .mem_to_reg(mem_wb_memtoreg),
        .read_data(mem_wb_read_data),
        .mem_alu_result(mem_wb_alu_result),
        .write_data(wb_write_data)
    );

endmodule
