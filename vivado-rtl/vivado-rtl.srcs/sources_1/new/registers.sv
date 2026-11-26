`timescale 1ns / 1ps

import shared_pkg::*;

module registers

// -----------------------------------------------------------------------------

// ports
(
    input logic clock,
    input logic reset,
    
    input  logic                 store_enable,
    input  logic [OPERAND_W-1:0] operand_a_in,
    input  logic [OPERAND_W-1:0] operand_b_in,
    input  logic [OPERAND_W-1:0] result_in,
    output logic [OPERAND_W-1:0] operand_a_reg [0:MEMORY_DEPTH-1],
    output logic [OPERAND_W-1:0] operand_b_reg [0:MEMORY_DEPTH-1],
    output logic [OPERAND_W-1:0] result_reg    [0:MEMORY_DEPTH-1]  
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
    
        if (store_enable) begin
            for (int i = 1; i < MEMORY_DEPTH-1; i++) begin
                operand_a_reg[i] <= operand_a_reg[i-1];
                operand_b_reg[i] <= operand_b_reg[i-1];
                result_reg[i]    <= result_reg[i-1];
            end
            operand_a_reg[0] <= operand_a_in;
            operand_b_reg[0] <= operand_b_in;
            result_reg[0]    <= result_in;
        end
        
    end
end

endmodule
