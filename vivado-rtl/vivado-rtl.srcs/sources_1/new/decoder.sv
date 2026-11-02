`timescale 1ns / 1ps

import shared_pkg::*;

module decoder (
    input instr_t       instr_in,
    output logic  [3:0] opcode_out,
    output logic  [7:0] num1_out,
    output logic  [7:0] num2_out
);

always_comb begin 

    opcode_out = instr_in.opcode;
    num1_out = instr_in.num1;
    num2_out = instr_in.num2;

end

    
endmodule
