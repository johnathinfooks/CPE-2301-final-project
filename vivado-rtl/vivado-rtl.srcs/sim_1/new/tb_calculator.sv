`timescale 1ns / 1ps

import shared_pkg::*;

module tb_calculator;

// -----------------------------------------------------------------------------

logic tb_clock = 1'b0;
always #(CLOCK_PERIOD / 2) tb_clock = ~tb_clock;

logic tb_reset;
logic tb_start;
logic [INSTRUCTION_W-1:0] tb_instruction;
logic [OPERAND_W-1:0] tb_result;
logic tb_busy;
logic tb_done;

logic [OPERAND_W-1:0] tb_operand_a;
logic [OPERAND_W-1:0] tb_operand_b;
opcode_t tb_opcode;
logic [OPERAND_W-1:0] tb_expected;

calculator dut (
    .clock(tb_clock),
    .reset(tb_reset),
    .start(tb_start),
    .instruction_in(tb_instruction),
    .last_result_out(tb_result),
    .busy(tb_busy),
    .done(tb_done)
);

// -----------------------------------------------------------------------------

initial begin

// -----------------------------------------------------------------------------
// 1 + 1
tb_operand_a = 1;
tb_operand_b = 1;
tb_opcode = ADD;
tb_expected = 2;
tb_reset = 1'b1;
tb_start = 1'b0;
tb_instruction = '0;
#(CLOCK_PERIOD*2);
tb_reset = 1'b0;

@(negedge tb_clock);
tb_instruction = {tb_operand_a, tb_operand_b, tb_opcode};
tb_start = 1'b1;

@(negedge tb_clock);
tb_start = 1'b0;

wait (tb_done);

@(negedge tb_clock);
if (tb_result !== tb_expected)
    $fatal(1, "[ tb_calculator FAIL ]: 1 + 1");
    
// -----------------------------------------------------------------------------
// 1 + 1
tb_operand_a = 96;
tb_operand_b = 42;
tb_opcode = ADD;
tb_expected = (96 + 42);
tb_reset = 1'b1;
tb_start = 1'b0;
tb_instruction = '0;
#(CLOCK_PERIOD*2);
tb_reset = 1'b0;

@(negedge tb_clock);
tb_instruction = {tb_operand_a, tb_operand_b, tb_opcode};
tb_start = 1'b1;

@(negedge tb_clock);
tb_start = 1'b0;

wait (tb_done);

@(negedge tb_clock);
if (tb_result !== tb_expected)
    $fatal(1, "[ tb_calculator FAIL ]: 96 + 42");

// -----------------------------------------------------------------------------


#(CLOCK_PERIOD * 2)
$display("[ tb_calculator PASS ]");
$finish();

end

endmodule

