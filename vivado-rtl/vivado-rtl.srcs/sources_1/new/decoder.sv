`timescale 1ns / 1ps

import shared_pkg::*;

module decoder

// -----------------------------------------------------------------------------

// ports
(
    input  logic                     clock,
    input  logic                     reset,
    input  logic                     enable,
    input  logic [INSTRUCTION_W-1:0] instruction_in,
    output logic [OPERAND_W-1:0]     operand_a_out,
    output logic [OPERAND_W-1:0]     operand_b_out,
    output opcode_t                  opcode_out
);

// -----------------------------------------------------------------------------

// bind the instruction input to operands
always_comb begin
    if (enable) begin
        operand_a_out = instruction_in[11:4];
        operand_b_out = instruction_in[19:12];
    end
end

// -----------------------------------------------------------------------------

// output selection of opcode
always_ff @(posedge clock) begin
    
    if (enable) begin
    
        case (instruction_in[3:0])
    
            4'b0000: begin
                opcode_out <= NUL;
            end
        
            4'b0001: begin
                opcode_out <= ADD;
            end
        
            4'b0010: begin
                opcode_out <= SUB;
            end
        
            4'b0011: begin
                opcode_out <= MUL;
            end
        
        endcase
    end
end

endmodule
