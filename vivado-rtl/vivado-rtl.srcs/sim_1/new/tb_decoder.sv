`timescale 1ns / 1ps

import shared_pkg::*;

module tb_decoder;

    instr_t tb_instr;
    logic [3:0] tb_opcode_out;
    logic [7:0] tb_num1_out;
    logic [7:0] tb_num2_out;

    decoder dut (
        .instr_in(tb_instr),
        .opcode_out(tb_opcode_out),
        .num1_out(tb_num1_out),
        .num2_out(tb_num2_out)
    );

    initial begin
        tb_instr.opcode = ADD;
        tb_instr.num1 = 8'd3;
        tb_instr.num2 = 8'd3;

        #1;
        $finish;
    end

endmodule