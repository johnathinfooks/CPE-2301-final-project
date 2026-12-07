`timescale 1ns / 1ps

import shared_pkg::*;

module top

// -----------------------------------------------------------------------------

(
    input  logic        clock,
    input  logic        reset,

    input  logic [15:0] switch,
    input  logic        cycle_opcode,
    input  logic        enter,

    output logic [3:0]  led,
    output logic [6:0]  seg,
    output logic [3:0]  an,
    output logic        dp
);

// -----------------------------------------------------------------------------
logic [OPERAND_W-1:0] top_result;
logic calculator_busy;
logic calculator_done;

opcode_t top_opcode_selection = NUL;

always_comb begin
    case (top_opcode_selection)
        NUL: led = 4'b0001;
        ADD: led = 4'b0010;
        SUB: led = 4'b0100;
        MUL: led = 4'b1000;   
    endcase
end

logic [32:0] cycle_count = 0;

always_ff @(posedge clock) begin

    if (reset) begin
        top_opcode_selection <= NUL;
        cycle_count <= '0;
    end
    
    // after cycle, need to wait 1/2 second
    else if (cycle_opcode && (cycle_count >= 20_000_000)) begin
        
        cycle_count <= '0;
        
        case (top_opcode_selection)
            
            NUL: begin
                top_opcode_selection <= ADD;
            end
            
            ADD: begin
                top_opcode_selection <= SUB;
            end
            
            SUB: begin
                top_opcode_selection <= MUL;
            end
            
            MUL: begin
                top_opcode_selection <= NUL;
            end
        endcase
    end
    
    else begin
        cycle_count <= cycle_count + 1'b1;
    end

end

// -----------------------------------------------------------------------------

logic calculator_start = 1'b0;
logic [32:0] enter_count = '0;

always_ff @(posedge clock) begin
    if (reset) begin
        enter_count      <= '0;
        calculator_start <= 1'b0;
    end
    else begin
        calculator_start <= 1'b0;

        if (enter && !calculator_busy &&
            (enter_count >= 20_000_000)) begin
            enter_count      <= '0;
            calculator_start <= 1'b1;
        end
        else begin
            enter_count <= enter_count + 1'b1;
        end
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

calculator calculator (
    .clock(clock),
    .reset(reset),
    .start(calculator_start),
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