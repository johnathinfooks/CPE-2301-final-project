`timescale 1ns / 1ps

import shared_pkg::*;

module calculator (
    input  logic                     clock,
    input  logic                     reset,
    input  logic                     start,
    input  logic [INSTRUCTION_W-1:0] instruction_in,
    output logic [OPERAND_W-1:0]     result_reg_out [0:MEMORY_DEPTH-1],
    output logic                     busy,
    output logic                     done
);

// -----------------------------------------------------------------------------

logic operand_reg_store_enable;
logic operator_reg_store_enable;
logic result_reg_store_enable;
logic reg_push_back_enable;
logic add_enable;
logic sub_enable;
logic mul_enable;
logic mul_done;
logic execution_done;

logic [OPERAND_W-1:0] operand_a_reg [0:MEMORY_DEPTH-1];
logic [OPERAND_W-1:0] operand_b_reg [0:MEMORY_DEPTH-1];
logic [OPERAND_W-1:0] result_reg    [0:MEMORY_DEPTH-1];
opcode_t              operator_reg  [0:MEMORY_DEPTH-1];

opcode_t opcode_in;
logic [OPERAND_W-1:0] operand_a_in;
logic [OPERAND_W-1:0] operand_b_in;
logic [OPERAND_W-1:0] add_result;
logic [OPERAND_W-1:0] sub_result;
logic [2*OPERAND_W-1:0] mul_result;
logic [OPERAND_W-1:0] execution_result;

assign opcode_in = opcode_t'(instruction_in[3:0]);
assign operand_a_in = instruction_in[19:12];
assign operand_b_in = instruction_in[11:4];
assign result_reg_out = result_reg;

// -----------------------------------------------------------------------------

controller controller (
    .clock(clock),
    .reset(reset),

    .start(start),
    .opcode_in(operator_reg[0]),
    .execution_done(execution_done),

    .operand_reg_store_enable(operand_reg_store_enable),
    .operator_reg_store_enable(operator_reg_store_enable),
    .result_reg_store_enable(result_reg_store_enable),
    .reg_push_back_enable(reg_push_back_enable),
    .add_enable(add_enable),
    .sub_enable(sub_enable),
    .mul_enable(mul_enable),

    .busy(busy),
    .done(done)
);

// -----------------------------------------------------------------------------

registers registers (
    .clock(clock),
    .reset(reset),

    .operand_enable(operand_reg_store_enable),
    .result_enable(result_reg_store_enable),
    .operator_enable(operator_reg_store_enable),
    .push_back_enable(reg_push_back_enable),

    .operand_a_in(operand_a_in),
    .operand_b_in(operand_b_in),
    .result_in(execution_result),
    .operator_in(opcode_in),

    .operand_a_reg(operand_a_reg),
    .operand_b_reg(operand_b_reg),
    .result_reg(result_reg),
    .operator_reg(operator_reg)
);

// -----------------------------------------------------------------------------

ripple_carry_adder_8b rc_adder (
    .clock(clock),
    .reset(reset),
    .enable(add_enable),

    .operand_a(operand_a_reg[0]),
    .operand_b(operand_b_reg[0]),
    .carry_in(1'b0),
    .sum(add_result),
    .carry_out()
);
// -----------------------------------------------------------------------------

subtractor_8b subtractor (
    .clock(clock),
    .reset(reset),
    .enable(sub_enable),
    .operand_a(operand_a_reg[0]),
    .operand_b(operand_b_reg[0]),
    .difference(sub_result),
    .carry_out()
);
// -----------------------------------------------------------------------------

multiplier multiplier (
    .clock(clock),
    .reset(reset),
    .enable(mul_enable),
    .operand_a(operand_a_reg[0]),
    .operand_b(operand_b_reg[0]),
    .product(mul_result),
    .done(mul_done)
);

// -----------------------------------------------------------------------------

always_comb begin
    case (operator_reg[0])
        ADD: execution_result = add_result;
        SUB: execution_result = sub_result;
        MUL: execution_result = mul_result[OPERAND_W-1:0];
        default: execution_result = '0;
    endcase
end

always_ff @(posedge clock) begin
    if (reset) begin
        execution_done  <= 1'b0;
    end
    else begin
        execution_done <= add_enable || sub_enable || mul_done;
    end
end
// -----------------------------------------------------------------------------
    
endmodule
