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
opcode_t              top_operator_reg  [0:MEMORY_DEPTH-1]; 

logic decoder_enable;
logic operand_enable;
logic result_enable;
logic operator_enable;

decoder decoder (
    .clock(clock),
    .reset(reset),
    .enable(decoder_enable),
    .instruction_in(instruction_in),
    .operand_a_out(top_operand_a),
    .operand_b_out(top_operand_b),
    .opcode_out(top_opcode)
);

registers registers (
    .clock(clock),
    .reset(reset),
    
    .operand_enable(operand_enable),
    .result_enable(result_enable),
    .operator_enable(operator_enable),
    
    .operand_a_in(top_operand_a),
    .operand_b_in(top_operand_b),
    .result_in(top_result),
    .operator_in(top_opcode),
    
    .operand_a_reg(top_operand_a_reg),
    .operand_b_reg(top_operand_b_reg),
    .result_reg(top_result_reg),
    .operator_reg(top_operator_reg)
);

ripple_carry_adder_8b rc_adder (
    .a(top_operand_a_reg[0]),
    .b(top_operand_b_reg[0]),
    .c_in(),
    .sum(top_result_reg[0]),
    .c_out()
);

// -----------------------------------------------------------------------------



// @todo: need to add enable to allow specific arithmetic; aka put enable on adder
// this is because we need to allow addition when it gets to the addition part

// @todo (Gia): registers needs a "push_back" for shifting every register back
// should be just pattern matching with what is there but for all registers


top_state_t top_state;

assign decoder_enable  = (top_state == DECODE);
assign operand_enable  = (top_state == STORE_OPERAND);
assign operator_enable = (top_state == STORE_OPERATOR);
assign result_enable   = (top_state == STORE_RESULT);

always_ff @(posedge clock) begin
 
    
    case (top_state)
    
        IDLE: begin
            if (instruction_in != 32'b0) begin
                top_state <= DECODE;
            end
        end
        
        DECODE: begin
            top_state <= STORE_OPERANDS;
        end
        
        STORE_OPERANDS: begin
            top_state <= STORE_OPERATOR;
        end
        
        EXECUTE: begin
            case (top_operator_reg[0])
                NUL: begin
                    top_state <= IDLE;
                end
                ADD: begin
                    // add enable
                end
                SUB: begin
                    // subtract enable
                end
                MUL: begin
                    // multiplication enable
                end
            endcase
        end
        
        PUSH_BACK: begin
            top_state <= IDLE;
        end
        
        default: begin
            top_state <= IDLE;
        end
    
    endcase

end

endmodule
