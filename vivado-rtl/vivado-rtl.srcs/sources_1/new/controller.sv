`timescale 1ns / 1ps

import shared_pkg::*;

module controller

// -----------------------------------------------------------------------------

(
    input logic clock,
    input logic reset,
    
    input logic start,
    input opcode_t opcode_in,
    input logic execution_done,
    
    output logic decoder_enable,
    output logic operand_reg_store_enable,
    output logic operator_reg_store_enable,
    output logic result_reg_store_enable,
    output logic reg_push_back_enable,
    
    output logic add_enable,
    output logic sub_enable,
    output logic mul_enable,
    
    output logic busy,
    output logic done
);

// -----------------------------------------------------------------------------

controller_state_t state = IDLE;
controller_state_t next_state;

always_ff @(posedge clock) begin

    if (reset) begin
        state <= IDLE;
        done  <= 1'b0;
    end
    
    else begin
        state <= next_state;
        done  <= (state == PUSH_BACK); // PUSH_BACK is the last state
    end
end

// -----------------------------------------------------------------------------

always_comb begin

    next_state = state;
    
    // default initial state
    decoder_enable           = 1'b0;
    operand_reg_store_enable = 1'b0;
    operator_reg_store_enable = 1'b0;
    result_reg_store_enable  = 1'b0;
    reg_push_back_enable     = 1'b0;

    add_enable = 1'b0;
    sub_enable = 1'b0;
    mul_enable = 1'b0;

    busy = 1'b1;
    
    // the 'combinational part' of the state machine; 'binds behavior'
    
    case (state)
    
        IDLE: begin
            busy <= 1'b0;
            if (start) begin
                next_state <= DECODE;
            end
        end
        
        DECODE: begin
            decoder_enable = 1'b1;
            next_state     = STORE_OPERANDS;
        end
        
        STORE_OPERANDS: begin
            operand_reg_store_enable = 1'b1;
            operator_reg_store_enable = 1'b1;
            next_state = EXECUTE;
        end
        
        EXECUTE: begin
            case (opcode_in)
                NUL: next_state = IDLE;
                ADD: add_enable = 1'b1;
                SUB: sub_enable = 1'b1;
                MUL: mul_enable = 1'b1;
                default: next_state = IDLE;
            endcase
            
            if (execution_done) begin
                next_state = STORE_RESULT;
            end
        end
        
        STORE_RESULT: begin
            result_reg_store_enable = 1'b1;
            next_state              = PUSH_BACK;
        end
        
        PUSH_BACK: begin
            reg_push_back_enable = 1'b1;
            next_state = IDLE;
        end
        
        default: begin
            next_state = IDLE;
        end
    
    endcase
end

endmodule
