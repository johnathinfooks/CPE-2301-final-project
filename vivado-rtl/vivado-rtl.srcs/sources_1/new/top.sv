`timescale 1ns / 1ps

import shared_pkg::*;

module top

// -----------------------------------------------------------------------------

// ports
(
    input logic        clock,
    input logic        reset,
    input logic [31:0] instruction_in
);

// -----------------------------------------------------------------------------

// registers
logic [31:0] instruction_reg;
logic [7:0] operand_a_reg;
logic [7:0] operand_b_reg;
opcode_t opcode_reg;
logic [7:0] result_reg;

// -----------------------------------------------------------------------------

logic decoder_enable;
decoder decoder (
    .clock(clock),
    .reset(reset),
    .enable(decoder_enable),
    .instruction_in(instruction_reg),
    .operand_a_out(operand_a_reg),
    .operand_b_out(operand_b_reg),
    .opcode_out(opcode_reg)
);

// -----------------------------------------------------------------------------

// state machine for control
top_state_t top_state = IDLE;

always_ff @(posedge clock) begin

    case (top_state)
    
        IDLE: begin
            decoder_enable <= 1'b0;
            if (instruction_reg != '0) begin
                top_state <= FETCH;
            end
            else begin
                top_state <= IDLE;
            end
        end
        
        FETCH: begin
            top_state <= DECODE;
        end
        
        DECODE: begin
            decoder_enable <= 1'b1;
            top_state <= EXECUTE;
        end
        
        EXECUTE: begin
            decoder_enable <= 1'b0;
            top_state <= IDLE;
        end
    
    endcase

end

endmodule
