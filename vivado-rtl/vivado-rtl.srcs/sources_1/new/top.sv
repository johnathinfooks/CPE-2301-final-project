`timescale 1ns / 1ps

import shared_pkg::*;

module top

// -----------------------------------------------------------------------------

(
    input  logic        clock,
    input  logic        reset,

    input  logic [15:0] switch,
    input  logic        cycle_opcode,
    input  logic        cycle_operand_a_reg,
    input  logic        cycle_operand_b_reg,
    input  logic        enter,

    output logic [3:0]  opcode_led,
    output logic [15:6] led,
    output logic [6:0]  seg,
    output logic [3:0]  an,
    output logic        dp
);

// -----------------------------------------------------------------------------

logic [OPERAND_W-1:0] top_result_reg [0:MEMORY_DEPTH-1];
logic calculator_busy;
logic calculator_done;

opcode_t top_opcode_selection = NUL;

always_comb begin
    case (top_opcode_selection)
        NUL: opcode_led = 4'b0001;
        ADD: opcode_led = 4'b0010;
        SUB: opcode_led = 4'b0100;
        MUL: opcode_led = 4'b1000;   
    endcase
end

logic [31:0] cycle_count = 0;

always_ff @(posedge clock) begin

    if (reset) begin
        top_opcode_selection <= NUL;
        cycle_count <= '0;
    end
    
    // after cycle, need to wait 1/2 second
    else if (cycle_opcode && (cycle_count >= DEBOUNCE_PERIOD)) begin
        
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
logic [31:0] enter_count = '0;

always_ff @(posedge clock) begin
    if (reset) begin
        enter_count      <= '0;
        calculator_start <= 1'b0;
    end
    else begin
        calculator_start <= 1'b0;

        if (enter && !calculator_busy &&
            (enter_count >= DEBOUNCE_PERIOD)) begin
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
operand_register_depth_t operand_a_register_depth;
operand_register_depth_t operand_b_register_depth;

always_comb begin
    case (operand_a_register_depth)
        ZERO: begin
            top_instruction[19:12] = switch[15:8];
            led[15:11] = 5'b00001;
        end
        
        ONE: begin
            top_instruction[19:12] = top_result_reg[1];
            led[15:11] = 5'b00010;
        end
        
        TWO: begin
            top_instruction[19:12] = top_result_reg[2];
            led[15:11] = 5'b00100;
        end
        
        THREE: begin
            top_instruction[19:12] = top_result_reg[3];
            led[15:11] = 5'b01000;
        end
        
        FOUR: begin
            top_instruction[19:12] = top_result_reg[4];
            led[15:11] = 5'b10000;
        end
        
        default: begin
            top_instruction[19:12] = switch[15:8];
            led[15:11] = 5'b00001;
        end
    endcase
    
    case (operand_b_register_depth)
        ZERO: begin
            top_instruction[11:4] = switch[7:0];
            led[10:6] = 5'b00001;
        end
        
        ONE: begin
            top_instruction[11:4] = top_result_reg[1];
            led[10:6] = 5'b00010;
        end
        
        TWO: begin
            top_instruction[11:4] = top_result_reg[2];
            led[10:6] = 5'b00100;
        end
        
        THREE: begin
            top_instruction[11:4] = top_result_reg[3];
            led[10:6] = 5'b01000;
        end
        
        FOUR: begin
            top_instruction[11:4] = top_result_reg[4];
            led[10:6] = 5'b10000;
        end
        
        default: begin
            top_instruction[11:4] = switch[7:0];
            led[10:6] = 5'b00001;
        end
    endcase
end

logic [31:0] operand_a_register_depth_count = 0;
always_ff @(posedge clock) begin

    if (reset) begin
        operand_a_register_depth <= ZERO;
        operand_a_register_depth_count <= '0;
    end
    
    else if (cycle_operand_a_reg && (operand_a_register_depth_count >= DEBOUNCE_PERIOD)) begin
        operand_a_register_depth_count <= '0;
        case (operand_a_register_depth)
            ZERO:  operand_a_register_depth <= ONE;
            ONE:   operand_a_register_depth <= TWO;
            TWO:   operand_a_register_depth <= THREE;
            THREE: operand_a_register_depth <= FOUR;
            FOUR:  operand_a_register_depth <= ZERO;
            default: operand_a_register_depth <= ZERO;
        endcase
    end
    
    else begin
        operand_a_register_depth_count = operand_a_register_depth_count + 1'b1;
    end
end

logic [31:0] operand_b_register_depth_count = 0;
always_ff @(posedge clock) begin

    if (reset) begin
        operand_b_register_depth <= ZERO;
        operand_b_register_depth_count <= '0;
    end
    
    else if (cycle_operand_b_reg && (operand_b_register_depth_count >= DEBOUNCE_PERIOD)) begin
        operand_b_register_depth_count <= '0;
        case (operand_b_register_depth)
            ZERO:  operand_b_register_depth <= ONE;
            ONE:   operand_b_register_depth <= TWO;
            TWO:   operand_b_register_depth <= THREE;
            THREE: operand_b_register_depth <= FOUR;
            FOUR:  operand_b_register_depth <= ZERO;
            default: operand_b_register_depth <= ZERO;
        endcase
    end
    
    else begin
        operand_b_register_depth_count = operand_b_register_depth_count + 1'b1;
    end
end

assign top_instruction[3:0] = top_opcode_selection;

// -----------------------------------------------------------------------------

calculator calculator (
    .clock(clock),
    .reset(reset),
    .start(calculator_start),
    .instruction_in(top_instruction),
    .result_reg_out(top_result_reg),
    .busy(calculator_busy),
    .done(calculator_done)
);

// -----------------------------------------------------------------------------

seven_segment_display_controller display_controller (
    .clock(clock),
    .reset(reset),
    .result_in(top_result_reg[1]),
    .seg(seg),
    .an(an),
    .dp(dp)
);

endmodule