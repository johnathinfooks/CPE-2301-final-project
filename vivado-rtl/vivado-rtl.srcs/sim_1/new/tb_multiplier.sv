`timescale 1ns / 1ps
module tb_multiplier;

    logic clock = 1'b0;
    logic reset;
    logic enable;
    logic [7:0] operand_a;
    logic [7:0] operand_b;
    logic [15:0] product;
    logic done;

    integer cycles;

    always #5 clock = ~clock;

    multiplier dut (
        .clock(clock),
        .reset(reset),
        .enable(enable),
        .operand_a(operand_a),
        .operand_b(operand_b),
        .product(product),
        .done(done)
    );

    task automatic test_multiply(
        input logic [7:0] a,
        input logic [7:0] b,
        input logic [15:0] expected
    );
        begin
            @(negedge clock);
            operand_a = a;
            operand_b = b;
            enable = 1'b1;

            // Give the multiplier a one-cycle enable pulse.
            @(negedge clock);
            enable = 1'b0;

            // Wait for done, with a timeout.
            cycles = 0;
            while ((done !== 1'b1) && (cycles < 20)) begin
                @(negedge clock);
                cycles = cycles + 1;
            end

            if (done !== 1'b1)
                $fatal(1, "Timed out: %0d * %0d", a, b);

            if (product !== expected)
                $fatal(1, "%0d * %0d: expected %0d, got %0d",
                       a, b, expected, product);

            $display("PASS: %0d * %0d = %0d", a, b, product);

            // Wait for done to clear before starting the next operation.
            wait (done === 1'b0);
        end
    endtask

    initial begin
        reset = 1'b1;
        enable = 1'b0;
        operand_a = '0;
        operand_b = '0;

        repeat (2) @(negedge clock);
        reset = 1'b0;

        test_multiply(8'd7,   8'd6,   16'd42);
        test_multiply(8'd0,   8'd9,   16'd0);
        test_multiply(8'd15,  8'd15,  16'd225);
        test_multiply(8'd255, 8'd255, 16'd65025);

        $display("All multiplier tests passed.");
        $finish;
    end

endmodule