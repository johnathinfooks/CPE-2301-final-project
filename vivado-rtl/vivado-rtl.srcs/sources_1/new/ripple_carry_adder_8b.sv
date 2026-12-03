`timescale 1ns / 1ps

module ripple_carry_adder_8b (
    input  logic       clock,
    input  logic       reset,
    input  logic       enable,

    input  logic [7:0] operand_a,
    input  logic [7:0] operand_b,
    input  logic       carry_in,
    output logic [7:0] sum,
    output logic       carry_out
);

    logic c1, c2, c3, c4, c5, c6, c7;
    logic [7:0] sum_comb;
    logic carry_out_comb;

    full_adder FA0(
        .a(operand_a[0]),
        .b(operand_b[0]),
        .c_in(carry_in),
        .sum(sum_comb[0]),
        .c_out(c1)
    );

    full_adder FA1(
        .a(operand_a[1]),
        .b(operand_b[1]),
        .c_in(c1),
        .sum(sum_comb[1]),
        .c_out(c2)
    );

    full_adder FA2(
        .a(operand_a[2]),
        .b(operand_b[2]),
        .c_in(c2),
        .sum(sum_comb[2]),
        .c_out(c3)
    );

    full_adder FA3(
        .a(operand_a[3]),
        .b(operand_b[3]),
        .c_in(c3),
        .sum(sum_comb[3]),
        .c_out(c4)
    );

    full_adder FA4(
        .a(operand_a[4]),
        .b(operand_b[4]),
        .c_in(c4),
        .sum(sum_comb[4]),
        .c_out(c5)
    );

    full_adder FA5(
        .a(operand_a[5]),
        .b(operand_b[5]),
        .c_in(c5),
        .sum(sum_comb[5]),
        .c_out(c6)
    );

    full_adder FA6(
        .a(operand_a[6]),
        .b(operand_b[6]),
        .c_in(c6),
        .sum(sum_comb[6]),
        .c_out(c7)
    );

    full_adder FA7(
        .a(operand_a[7]),
        .b(operand_b[7]),
        .c_in(c7),
        .sum(sum_comb[7]),
        .c_out(carry_out_comb)
    );

    always_ff @(posedge clock) begin
        if (reset) begin
            sum       <= '0;
            carry_out <= 1'b0;
        end
        else if (enable) begin
            sum       <= sum_comb;
            carry_out <= carry_out_comb;
        end
    end

endmodule : ripple_carry_adder_8b