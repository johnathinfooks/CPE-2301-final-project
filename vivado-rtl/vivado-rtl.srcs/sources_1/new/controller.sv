`timescale 1ns / 1ps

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




endmodule
