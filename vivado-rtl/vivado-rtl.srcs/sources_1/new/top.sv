`timescale 1ns / 1ps

import shared_pkg::*;

module top

// -----------------------------------------------------------------------------

(
    input  logic        clock,
    input  logic        reset,          // Button Up
    
    input  logic [15:0] switch,
    input  logic        btn_opcode,            // Opcode Button
    input  logic        enter,            // Enter Button
    output logic [3:0]  led,
    // 7 seg
    output logic [6:0]  seg,
    output logic [3:0]  an,
    output logic        dp
);

// -----------------------------------------------------------------------------

opcode_t top_opcode_selection = NUL;

    logic btn_opcode_prev = 1'b0;
    logic btn_opcode_pressed;

    always_ff @(posedge clock) begin
        btn_opcode_prev <= btn_opcode;
    end

// when pressed, only cycle once
assign btn_opcode_pressed = btn_opcode & ~btn_opcode_prev;

always_ff @(posedge clock) begin

    if (reset) begin
        top_opcode_selection <= NUL;
        led[0] <= 1'b1;
        led[1] <= 1'b0;
        led[2] <= 1'b0;
        led[3] <= 1'b0;
    end
    

    else if (btn_opcode_pressed) begin
    
        case(top_opcode_selection)
        
            NUL: begin
                top_opcode_selection <= ADD;
                led[0] <= 1'b1;
                led[1] <= 1'b0;
                led[2] <= 1'b0;
                led[3] <= 1'b0;
            end
            

            ADD: begin
                top_opcode_selection <= SUB;
                led[0] <= 1'b0;
                led[1] <= 1'b1;
                led[2] <= 1'b0;
                led[3] <= 1'b0;
            end

            SUB: begin
                top_opcode_selection <= MUL;
                led[0] <= 1'b0;
                led[1] <= 1'b0;
                led[2] <= 1'b1;
                led[3] <= 1'b0;
            end

            MUL: begin
                top_opcode_selection <= NUL;
                led[0] <= 1'b0;
                led[1] <= 1'b0;
                led[2] <= 1'b0;
                led[3] <= 1'b1;
            end

            default: top_opcode_selection <= NUL;

         endcase
     end
end

// -----------------------------------------------------------------------------

logic [INSTRUCTION_W-1:0] top_instruction;

always_comb begin
    top_instruction[19:12] = switch[15:8];
    top_instruction[11:4]  = switch[7:0];
    top_instruction[3:0]   = top_opcode_selection;
end

// -----------------------------------------------------------------------------

logic [OPERAND_W-1:0] top_result;
logic                 calculator_busy;
logic                 calculator_done;
calculator calculator (
    .clock(clock),
    .reset(reset),
    .start(enter),
    .instruction_in(top_instruction),
    .last_result_out(top_result),
    .busy(calculator_busy),
    .done(calculator_done)
);

// -----------------------------------------------------------------------------

seven_segment_display_controller display_controller (
    .clock(clock),
    .reset(reset),
    .result_in(top_result),
    .seg(seg),
    .an(an),
    .dp(dp)
);

endmodule
