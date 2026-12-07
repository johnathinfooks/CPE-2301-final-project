`timescale 1ns / 1ps

module tb_subtractor;

    logic clock = 1'b0;
    logic reset;
    logic enable;
    logic [7:0] operand_a;
    logic [7:0] operand_b;
    wire [7:0] difference;
    wire carry_out;

    always #5 clock = ~clock;

    subtractor_8b dut (
        .clock(clock),
        .reset(reset),
        .enable(enable),
        .operand_a(operand_a),
        .operand_b(operand_b),
        .difference(difference),
        .carry_out(carry_out)
    );

    task automatic test_subtract(
        input logic [7:0] a,
        input logic [7:0] b,
        input logic [7:0] expected_difference,
        input logic expected_carry
    );
        begin
            @(negedge clock);
            operand_a = a;
            operand_b = b;
            enable = 1'b1;

            // The adder registers the result at the rising edge.
            @(negedge clock);
            enable = 1'b0;

            if ((difference !== expected_difference) ||
                (carry_out !== expected_carry)) begin
                $fatal(1,
                    "%0d - %0d: expected difference %0d, carry %b; got difference %0d, carry %b",
                    a, b, expected_difference, expected_carry,
                    difference, carry_out);
            end

            $display("PASS: %0d - %0d = %0d, carry = %b",
                     a, b, difference, carry_out);
        end
    endtask

    initial begin
        reset = 1'b1;
        enable = 1'b0;
        operand_a = '0;
        operand_b = '0;

        repeat (2) @(negedge clock);
        reset = 1'b0;

        test_subtract(8'd150, 8'd67, 8'd83, 1'b1);

        $display("All subtractor tests passed.");
        $finish;
    end

endmodule