`timescale 1ns / 1ps

import shared_pkg::*;

module calculator

// -----------------------------------------------------------------------------

(
    input  logic                     clock,
    input  logic                     reset,
    input  logic                     start,
    input  logic [INSTRUCTION_W-1:0] instruction_in,
    output logic [OPERAND_W-1:0]     result_out,
    output logic                     busy,
    output logic                     done
);



endmodule
