// forwarding_mux.v - Selects the correct value for one ALU input.

/* 
select:
00 = register-file value
01 = MEM/WB value
10 = EX/MEM value
*/

`timescale 1ns / 1ps

module forwarding_mux (
    input wire [1:0]  select,
    input wire [31:0] register_value, // Original register value
    input wire [31:0] ex_mem_value, // EX/MEM ALU result
    input wire [31:0] mem_wb_value, // Value to be written to MEM/WB Stage

    output reg [31:0] mux_out // Selected value sent to ALU
);

    always @(*) begin
        case (select)
            2'b10: mux_out = ex_mem_value; // Case 10: Forward new ALU result
            2'b01: mux_out = mem_wb_value; // Case 01: Forward WB stage value

            default: mux_out = register_value; // Case 00: Forward regiter-file value
        endcase
    end

endmodule
