`timescale 1ns / 1ps

module multiplier (
    input  logic        clock,
    input  logic        reset,
    input  logic        enable,
    input  logic [7:0]  operand_a,
    input  logic [7:0]  operand_b,
    output wire [15:0]  product,
    output wire         done
);

    typedef enum logic [2:0] {
        IDLE,
        START,
        RUN,
        FINISH
    } state_t;

    state_t state, next_state;

    logic [7:0] operand_a_reg;
    logic [7:0] operand_b_reg;
    logic       enable_previous;

    logic [3:0] bit_count;

    logic [15:0] multiplicand_value;
    logic [7:0]  multiplier_value;

    logic [1:0] multiplicand_select;
    logic [1:0] multiplier_select;
    logic       accumulator_load;
    logic       accumulator_clear;

    // Capture operands when enable first goes high.
    always_ff @(posedge clock or posedge reset) begin
        if (reset) begin
            state           <= IDLE;
            operand_a_reg   <= '0;
            operand_b_reg   <= '0;
            enable_previous <= 1'b0;
            bit_count       <= '0;
        end else begin
            state           <= next_state;
            enable_previous <= enable;

            if ((state == IDLE) && enable && !enable_previous) begin
                operand_a_reg <= operand_a;
                operand_b_reg <= operand_b;
                bit_count     <= '0;
            end else if ((state == RUN) && (bit_count < 4'd7)) begin
                bit_count <= bit_count + 1'b1;
            end
        end
    end

    // Control the shift registers and accumulator.
    always_comb begin
        next_state         = state;
        multiplicand_select = 2'b11;  // Hold
        multiplier_select   = 2'b11;  // Hold
        accumulator_load    = 1'b0;
        accumulator_clear   = 1'b0;

        case (state)
            IDLE: begin
                if (enable && !enable_previous)
                    next_state = START;
            end

            START: begin
                multiplicand_select = 2'b00;  // Load
                multiplier_select   = 2'b00;  // Load
                accumulator_clear   = 1'b1;
                next_state          = RUN;
            end

            RUN: begin
                multiplicand_select = 2'b01;  // Shift left
                multiplier_select   = 2'b10;  // Shift right
                accumulator_load    = multiplier_value[0];

                if (bit_count == 4'd7)
                    next_state = FINISH;
            end

            FINISH: begin
                next_state = IDLE;
            end

            default: begin
                next_state = IDLE;
            end
        endcase
    end

    assign done = (state == FINISH);

    shift_register #(
        .SIZE(16)
    ) multiplicand_register (
        .clock(clock),
        .reset(reset),
        .data_in({8'b0, operand_a_reg}),
        .select(multiplicand_select),
        .data_out(multiplicand_value)
    );

    shift_register #(
        .SIZE(8)
    ) multiplier_register (
        .clock(clock),
        .reset(reset),
        .data_in(operand_b_reg),
        .select(multiplier_select),
        .data_out(multiplier_value)
    );

    accumulator #(
        .SIZE(16)
    ) product_accumulator (
        .clock(clock),
        .reset(reset),
        .clear(accumulator_clear),
        .load(accumulator_load),
        .data_in(multiplicand_value),
        .data_out(product)
    );

endmodule