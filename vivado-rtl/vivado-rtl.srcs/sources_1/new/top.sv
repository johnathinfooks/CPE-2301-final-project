`timescale 1ns / 1ps

import shared_pkg::*;

module top

(
    input logic clock,
    input logic reset 
);

// registers
// current instruction at t = - 1
logic [31:0] instruction_reg;
// values after decode: t = 0
logic [7:0] operand_a_reg;
logic [7:0] operand_b_reg;
opcode_t opcode_reg;
// after operation: t = however long it takes
logic [7:0] result_reg;

// decoder

decoder top_decoder (
    .clock(clock),
    .reset(reset),
    .instruction_in(instruction_reg),
    .operand_a_out(operand_a_reg),
    .operand_b_out(operand_b_reg),
    .opcode_out(opcode_reg)
);

endmodule
