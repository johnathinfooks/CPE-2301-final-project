`timescale 1ns / 1ps

import shared_pkg::*;

module tb_decoder;

// -----------------------------------------------------------------------------

logic clock = 0;
always #10 clock = ~clock;
logic reset = 0;

// -----------------------------------------------------------------------------

logic        tb_enable;
logic [31:0] tb_instruction_in;
logic [7:0]  tb_operand_a;
logic [7:0]  tb_operand_b;
opcode_t     tb_opcode;

logic [7:0]  exp_operand_a;
logic [7:0]  exp_operand_b;
opcode_t     exp_opcode;

// -----------------------------------------------------------------------------

decoder dut (
    .clock(clock),
    .reset(reset),
    .enable(tb_enable),
    .instruction_in(tb_instruction_in),
    .operand_a_out(tb_operand_a),
    .operand_b_out(tb_operand_b),
    .opcode_out(tb_opcode)
);

initial begin

    reset = 1'b1;
    tb_instruction_in = '0;

    @(negedge clock);
    reset = 1'b0;

// ------------------------------
// 1 + 1
    
    tb_enable = 1'b1;
    tb_instruction_in = {12'b0, 8'd1, 8'd1, 4'(ADD)};
    exp_operand_a = {8'd1};
    exp_operand_b = {8'd1};
    exp_opcode = ADD;
    
    @(posedge clock);
    #1;
    
    assert (tb_operand_a === exp_operand_a) else $fatal(1, "operand_a mismatch");
    assert (tb_operand_b === exp_operand_b) else $fatal(1, "operand_b mismatch");
    assert (tb_opcode === exp_opcode) else $fatal(1, "opcode mismatch");
    
// ------------------------------
// 230 - 111

    @(negedge clock);
    
    tb_enable = 1'b1;
    tb_instruction_in = {12'b0, 8'd111, 8'd230, 4'(SUB)};
    exp_operand_a = {8'd230};
    exp_operand_b = {8'd111};
    exp_opcode = SUB;
    
    @(posedge clock);
    #1;
    
    assert (tb_operand_a === exp_operand_a) else $fatal(1, "operand_a mismatch");
    assert (tb_operand_b === exp_operand_b) else $fatal(1, "operand_b mismatch");
    assert (tb_opcode === exp_opcode) else $fatal(1, "opcode mismatch");
    
// ------------------------------
// 12 * 0

    @(negedge clock);
    
    tb_enable = 1'b1;
    tb_instruction_in = {12'b0, 8'd0, 8'd12, 4'(MUL)};
    exp_operand_a = {8'd12};
    exp_operand_b = {8'd0};
    exp_opcode = MUL;
    
    @(posedge clock);
    #1;
    
    assert (tb_operand_a === exp_operand_a) else $fatal(1, "operand_a mismatch");
    assert (tb_operand_b === exp_operand_b) else $fatal(1, "operand_b mismatch");
    assert (tb_opcode === exp_opcode) else $fatal(1, "opcode mismatch");
    
// ------------------------------
// 1 + 1 but without enable (do nothing)

    @(negedge clock);
    
    tb_enable = 1'b0;
    tb_instruction_in = {12'b0, 8'd1, 8'd1, 4'(ADD)};
    exp_operand_a = {8'd12};
    exp_operand_b = {8'd0};
    exp_opcode = MUL;
    
    @(posedge clock);
    #1;
    
    assert (tb_operand_a === exp_operand_a) else $fatal(1, "operand_a mismatch");
    assert (tb_operand_b === exp_operand_b) else $fatal(1, "operand_b mismatch");
    assert (tb_opcode === exp_opcode) else $fatal(1, "opcode mismatch");
    
// ------------------------------

    $display("[ TB ]: Tests pass");
    $finish; 
end

endmodule