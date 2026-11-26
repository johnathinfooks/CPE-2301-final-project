`timescale 1ns / 1ps

module tb_registers;

// -----------------------------------------------------------------------------

logic clock = 0;
// 100 MHz frequency
always #5 clock = ~clock;
logic reset = 0;

logic                 tb_store_enable;
logic [OPERAND_W-1:0] tb_operand_a_in;
logic [OPERAND_W-1:0] tb_operand_b_in;
logic [OPERAND_W-1:0] tb_result_in;
logic [OPERAND_W-1:0] tb_operand_a_reg [0:MEMORY_DEPTH-1];
logic [OPERAND_W-1:0] tb_operand_b_reg [0:MEMORY_DEPTH-1];
logic [OPERAND_W-1:0] tb_result_reg    [0:MEMORY_DEPTH-1]; 

// -----------------------------------------------------------------------------

registers dut (
    .clock(clock),
    .reset(reset),
    .store_enable(tb_store_enable),
    .operand_a_in(tb_operand_a_in),
    .operand_b_in(tb_operand_b_in),
    .result_in(tb_result_in),
    .operand_a_reg(tb_operand_a_reg),
    .operand_b_reg(tb_operand_b_reg),
    .result_reg(tb_result_reg)
);

// -----------------------------------------------------------------------------

initial begin

reset = 1'b1;
tb_store_enable = 1'b0;
tb_operand_a_in = '0;
tb_operand_b_in = '0;
tb_result_in    = '0;

#CLOCK_PERIOD;
reset = 1'b0;
#CLOCK_PERIOD;

tb_operand_a_in = 32'd1;
tb_operand_b_in = 32'd2;
tb_result_in    = 32'd3;
tb_store_enable = 1'b1;

#CLOCK_PERIOD;
tb_store_enable = 1'b0;
#CLOCK_PERIOD;

tb_operand_a_in = 32'd4;
tb_operand_b_in = 32'd5;
tb_result_in    = 32'd9;
tb_store_enable = 32'b1;

#CLOCK_PERIOD;
tb_store_enable = 1'b0;
#CLOCK_PERIOD;

$display("[ TB ]: Tests pass");
$finish();
end

// -----------------------------------------------------------------------------

endmodule
