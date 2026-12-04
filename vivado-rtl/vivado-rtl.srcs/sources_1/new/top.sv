`timescale 1ns / 1ps

import shared_pkg::*;

module top

// -----------------------------------------------------------------------------

(
    input  logic        clock,
    input  logic        reset,
    
    input  logic [15:0] switch,
    output logic [3:0] led
);

// -----------------------------------------------------------------------------

logic [INSTRUCTION_W-1:0] top_instruction;

always_comb begin
    top_instruction[19:12] = switch[15:8];
    top_instruction[11:4] = switch[7:0];
end

// -----------------------------------------------------------------------------

opcode_t top_opcode_selection = NUL;

always_ff @(posedge clock) begin

    if (reset) begin
        top_opcode_selection = NUL;
    end
    
    else begin
        // state machine to cycle between current opcode
    end

end

endmodule
