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
logic [OPERAND_W-1:0] tb_result_reg [0:MEMORY_DEPTH-1];
logic [OPERAND_W-1:0] tb_result;
assign tb_result = tb_result_reg[1];

calculator dut (
    .clock(tb_clock),
    .reset(tb_reset),
    .start(tb_start),
    .instruction_in(tb_instruction),
    .result_reg_out(tb_result_reg),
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
    

// 57 + 30
tb_operand_a = 57;
tb_operand_b = 30;
tb_opcode = ADD;
tb_expected = 87;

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
    $fatal(1, "[ tb_calculator FAIL ]: 57 + 30");

// -----------------------------------------------------------------------------
// Subtraction
// 98 - 54
tb_operand_a = 98;
tb_operand_b = 54;
tb_opcode = SUB;
tb_expected = 44;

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
    $fatal(1, "[ tb_calculator FAIL ]: 94 - 54");
    

// 4 - 2
tb_operand_a = 4;
tb_operand_b = 2;
tb_opcode = SUB;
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
    $fatal(1, "[ tb_calculator FAIL ]: 4 - 2");


// -----------------------------------------------------------------------------
// Multiplier
// 2 x 2
tb_operand_a = 2;
tb_operand_b = 2;
tb_opcode = MUL;
tb_expected = 4;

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
    $fatal(1, "[ tb_calculator FAIL ]: 2 X 2");
    

// 3 X 3
tb_operand_a = 3;
tb_operand_b = 3;
tb_opcode = MUL;
tb_expected = 9;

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
    $fatal(1, "[ tb_calculator FAIL ]: 3 X 3");

// -----------------------------------------------------------------------------


#(CLOCK_PERIOD * 2)
$display("[ tb_calculator PASS ]");
$finish();

end

endmodule

