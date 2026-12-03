`timescale 1ns / 1ps

import shared_pkg::*;

module registers

// -----------------------------------------------------------------------------

// ports
(
    input logic clock,
    input logic reset,
    
    input  logic                 operand_enable,
    input  logic                 result_enable,
    input  logic                 operator_enable,
    input  logic                 push_back_enable,
    
    input  logic [OPERAND_W-1:0] operand_a_in,
    input  logic [OPERAND_W-1:0] operand_b_in,
    input  logic [OPERAND_W-1:0] result_in,
    input  opcode_t              operator_in,
    
    output logic [OPERAND_W-1:0] operand_a_reg [0:MEMORY_DEPTH-1],
    output logic [OPERAND_W-1:0] operand_b_reg [0:MEMORY_DEPTH-1],
    output logic [OPERAND_W-1:0] result_reg    [0:MEMORY_DEPTH-1],
    output opcode_t              operator_reg  [0:MEMORY_DEPTH-1]
);

// -----------------------------------------------------------------------------

always_ff @(posedge clock) begin

    if (reset) begin
    
        for (int i = 0; i < MEMORY_DEPTH; i++) begin
            operand_a_reg[i] <= '0;
            operand_b_reg[i] <= '0;
            result_reg[i]    <= '0;
        end
        
    end
        
    else begin
    
        if (operand_enable) begin                                 
            for (int i = 1; i < MEMORY_DEPTH-1; i++) begin
                operand_a_reg[i] <= operand_a_reg[i-1];             // Operand a
                operand_b_reg[i] <= operand_b_reg[i-1];             //Operand b
            end
            operand_a_reg[0] <= operand_a_in;
            operand_b_reg[0] <= operand_b_in;
        end
        
        if (result_enable) begin                                 // Result Register
            for (int i = 1; i < MEMORY_DEPTH-1; i++) begin
                result_reg[i] <= result_reg[i-1];
            end
            result_reg[0] <= result_in;
        end
        
        if (operator_enable) begin                                 // Operator Register
            for (int i = 1; i < MEMORY_DEPTH-1; i++) begin
                operator_reg[i] <= operator_reg[i-1];
            end
            operator_reg[0] <= operator_in;
        end
        
        if (push_back_enable) begin
            for (int i = 1; i < MEMORY_DEPTH-1; i++) begin
                operand_a_reg[i] <= operand_a_reg[i-1];
                operand_b_reg[i] <= operand_b_reg[i-1];
                result_reg[i]    <= result_reg[i-1];
                operator_reg[i]  <= operator_reg[i-1];
            end
            operand_a_reg[0] <= operand_a_in;
            operand_b_reg[0] <= operand_b_in;
            result_reg[0]    <= result_in;
            operator_reg[0]  <= operator_in;
        end

    end
end

endmodule
