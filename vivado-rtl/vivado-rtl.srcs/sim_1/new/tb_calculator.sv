`timescale 1ns / 1ps

import shared_pkg::*;

module tb_calculator;

// -----------------------------------------------------------------------------

logic tb_clock;
always #(CLOCK_PERIOD / 2) tb_clock = ~tb_clock;

logic tb_reset;
logic tb_start;
logic [INSTRUCTION_W-1:0] tb_instruction;
logic [OPERAND_W-1:0] tb_result;
logic tb_busy;
logic tb_done;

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
tb_reset = 1'b1;
tb_start = 1'b0;
tb_instruction = '0;
#(CLOCK_PERIOD*2);
tb_reset = 1'b0;

@(negedge tb_clock);
tb_instruction = {8'd1, 8'd1, opcode_t'(ADD)};
tb_start = 1'b1;

@(negedge tb_clock);
tb_start = 1'b0;

wait (tb_done);

@(negedge tb_clock);
if (tb_result !== OPERAND_W'(2))
    $fatal(1, "[ TB FAIL ]: 1 + 1"); 

// -----------------------------------------------------------------------------

$display("[ TB PASS ]");
$finish();

end

endmodule

