// forwarding_unit.v - Controls forwarding paths into the execute-stage ALU.

/*
00 = register-file value
01 = MEM/WB writeback value
10 = EX/MEM ALU result
*/

`timescale 1ns / 1ps

module forwarding_unit (
    // Source registers used by the instruction in the Execute Stage
    input wire [4:0] id_ex_rs,
    input wire [4:0] id_ex_rt,

     // EX/MEM pipeline
    input wire       ex_mem_regwrite,
    input wire       ex_mem_memread,
    input wire [4:0] ex_mem_write_reg,

    // MEM/WB pipeline
    input wire       mem_wb_regwrite,
    input wire [4:0] mem_wb_write_reg,

    // Forwarding selections for the two ALU inputs
    output reg [1:0] forward_a,
    output reg [1:0] forward_b
);

    always @(*) begin
        // Default state: this use values read from the register file
        forward_a = 2'b00;
        forward_b = 2'b00;

        // Forward from EX/MEM for ALU instructions.
        // Can't forward an EX/MEM load because its ALU result is only the memory address, not the loaded data.
        if (ex_mem_regwrite &&
            !ex_mem_memread &&
            (ex_mem_write_reg != 5'b00000) &&
            (ex_mem_write_reg == id_ex_rs)) begin
            forward_a = 2'b10;
        end

        if (ex_mem_regwrite &&
            !ex_mem_memread &&
            (ex_mem_write_reg != 5'b00000) &&
            (ex_mem_write_reg == id_ex_rt)) begin
            forward_b = 2'b10;
        end

        // Forward from MEM/WB if EX/MEM is not forwarding
        if (mem_wb_regwrite &&
            (mem_wb_write_reg != 5'b00000) &&
            (mem_wb_write_reg == id_ex_rs) &&
            !(ex_mem_regwrite &&
              !ex_mem_memread &&
              (ex_mem_write_reg != 5'b00000) &&
              (ex_mem_write_reg == id_ex_rs))) begin
            forward_a = 2'b01;
        end

        if (mem_wb_regwrite &&
            (mem_wb_write_reg != 5'b00000) &&
            (mem_wb_write_reg == id_ex_rt) &&
            !(ex_mem_regwrite &&
              !ex_mem_memread &&
              (ex_mem_write_reg != 5'b00000) &&
              (ex_mem_write_reg == id_ex_rt))) begin
            forward_b = 2'b01;
        end
    end

endmodule
