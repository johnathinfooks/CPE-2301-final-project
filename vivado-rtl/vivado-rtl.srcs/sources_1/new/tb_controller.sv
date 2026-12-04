`timescale 1ns / 1ps

import shared_pkg::*;

module tb_controller;

    logic clock = 1'b0;
    always #5 clock = ~clock;

    logic reset;
    logic start;
    opcode_t opcode_in;
    logic execution_done;

    logic decoder_enable;
    logic operand_reg_store_enable;
    logic operator_reg_store_enable;
    logic result_reg_store_enable;
    logic reg_push_back_enable;

    logic add_enable;
    logic sub_enable;
    logic mul_enable;

    logic busy;
    logic done;

    controller dut (
        .clock(clock),
        .reset(reset),

        .start(start),
        .opcode_in(opcode_in),
        .execution_done(execution_done),

        .decoder_enable(decoder_enable),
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

    initial begin
        reset          = 1'b1;
        start          = 1'b0;
        opcode_in      = NUL;
        execution_done = 1'b0;

        repeat (2) @(posedge clock);

        @(negedge clock);
        reset = 1'b0;

// -----------------------------------------------------------------------------
// Start an ADD operation.
@(negedge clock);
opcode_in = ADD;
start     = 1'b1;

@(negedge clock);
start = 1'b0;

// Simulate the arithmetic unit taking several cycles.
wait (add_enable);
repeat (4) @(negedge clock);
execution_done = 1'b1;

@(negedge clock);
execution_done = 1'b0;

// Allow completion and leave time to view IDLE.
wait (done);
repeat (3) @(negedge clock);
// -----------------------------------------------------------------------------


        $display("tb_controller simulation complete.");
        $finish;
    end

endmodule