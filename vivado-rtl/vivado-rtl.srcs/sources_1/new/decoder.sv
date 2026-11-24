`timescale 1ns / 1ps

import shared_pkg::*;

module decoder

(
    input logic clock,
    input logic reset,
    
    input logic [31:0] instruction_in,
    output logic [7:0] operand_a_out,
    output logic [7:0] operand_b_out,
    output opcode_t opcode_out
);

always_comb begin
    operand_a_out = instruction_in[11:4];
    operand_b_out = instruction_in[19:12];
end

always_ff @(posedge clock) begin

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

endmodule
