// mem.v - Intruction Memory that stores MIPS instructions and outputs the instruction at the specified address

`timescale 1ns/1ps // time unit: 1 nanosecond, time precision: 1 picosecond

module mem(
    input wire clk, // Clock signal input (Clk)
    input wire rst, // Reset signal - rests the memory to its initial state
    input wire [31:0] addr,// 32-bit Address input (Program Counter)
    output reg [31:0] instr_out // 32-bit Instruction output (Instruction)
);

  // ORIGINAL
  // reg [31:0] mem [0:4294967295]; // 2^32 = 4,294,967,295 words of 32-bit memory (first 10 addresses contain our "Dummy Data")
  // NEW to accomodate for overflow error
    reg [31:0] mem [0:63];
    integer i;
  // END NEW
    
    initial begin
        // NEW again to accomodate for overflow error
        for (i = 0; i < 64; i = i + 1)
            mem[i] = 32'h00000000;
        //END NEW
        // The PC is byte-addressed, while this array stores one instruction
        // per entry.  Therefore PC 0, 4, 8, ... map to entries 0, 1, 2, ... .
        $readmemb("../data/instr.mem", mem);
    
    end

    // CHANGED: the PC counts in bytes (0, 4, 8, 12 ...) but each memory slot is one
    // whole 4-byte word, so we drop the bottom 2 bits: addr >> 2 = word number.
    // PC = 0  -> mem[0],  PC = 4 -> mem[1],  PC = 8 -> mem[2] ...

    always @(*) begin // Combinational Logic that outputs the instruction at the specified address
        //ORIGINAL
        //instr_out = mem[addr]; // instruction output is the value stored in the memory array at that address
        //NEW to accomodate yk
        if (addr[31:2] < 64) instr_out = mem[addr[31:2]];
        else instr_out = 32'h80000000;
        //END NEW
    end

endmodule






