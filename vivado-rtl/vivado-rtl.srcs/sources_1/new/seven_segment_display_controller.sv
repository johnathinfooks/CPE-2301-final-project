`timescale 1ns / 1ps

module seven_segment_display_controller (
    input  logic       clock,
    input  logic       reset,
    input  logic [7:0] result_in,

    output logic [6:0] seg,
    output logic [3:0] an,
    output logic       dp
);

logic [17:0] refresh_counter = '0;
logic [3:0] digit;

always_ff @(posedge clock) begin
    if (reset)
        refresh_counter <= '0;
    else
        refresh_counter <= refresh_counter + 1'b1;
end

always_comb begin
    an    = 4'b1111;
    digit = 4'd0;

    case (refresh_counter[17:16])
        2'b00: begin
            an    = 4'b1110;
            digit = result_in % 10;
        end

        2'b01: begin
            an    = 4'b1101;
            digit = (result_in / 10) % 10;
        end

        2'b10: begin
            an    = 4'b1011;
            digit = result_in / 100;
        end

        default: begin
            an    = 4'b1111;
            digit = 4'd0;
        end
    endcase

    // Segment order: gfedcba; 0 turns a segment on.
    case (digit)
        4'd0:    seg = 7'b1000000;
        4'd1:    seg = 7'b1111001;
        4'd2:    seg = 7'b0100100;
        4'd3:    seg = 7'b0110000;
        4'd4:    seg = 7'b0011001;
        4'd5:    seg = 7'b0010010;
        4'd6:    seg = 7'b0000010;
        4'd7:    seg = 7'b1111000;
        4'd8:    seg = 7'b0000000;
        4'd9:    seg = 7'b0010000;
        default: seg = 7'b1111111;
    endcase
end

assign dp = 1'b1;

endmodule
