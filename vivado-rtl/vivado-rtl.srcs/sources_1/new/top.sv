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

logic [OPERAND_W-1:0] top_operand_a;
logic [OPERAND_W-1:0] top_operand_b;
opcode_t              top_opcode;
logic [OPERAND_W-1:0] top_result;
logic [OPERAND_W-1:0] top_operand_a_reg [0:MEMORY_DEPTH-1];
logic [OPERAND_W-1:0] top_operand_b_reg [0:MEMORY_DEPTH-1];
logic [OPERAND_W-1:0] top_result_reg    [0:MEMORY_DEPTH-1];

logic decoder_enable;
decoder decoder (
    .clock(clock),
    .reset(reset),
    .enable(decoder_enable),
    .instruction_in(instruction_in),
    .operand_a_out(top_operand_a),
    .operand_b_out(top_operand_b),
    .opcode_out(top_opcode)
);

logic store_register_enable;
registers registers (
    .clock(clock),
    .reset(reset),
    .store_enable(store_register_enable),
    .operand_a_in(top_operand_a),
    .operand_b_in(top_operand_b),
    .result_in(top_result),
    .operand_a_reg(top_operand_a_reg),
    .operand_b_reg(top_operand_b_reg),
    .result_reg(top_result_reg)
);

// -----------------------------------------------------------------------------

// state machine for control
top_state_t top_state = IDLE;

always_ff @(posedge clock) begin

    case (top_state)
    
        IDLE: begin
            decoder_enable <= 1'b0;
            if (instruction_in != '0) begin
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
