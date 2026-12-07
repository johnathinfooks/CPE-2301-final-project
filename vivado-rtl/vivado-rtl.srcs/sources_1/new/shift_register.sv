`timescale 1ns / 1ps

module shift_register #(
    parameter int unsigned SIZE = 8
) (
    input  logic            clock,
    input  logic            reset,
    input  logic [SIZE-1:0] data_in,
    input  logic [1:0]      select,
    output logic [SIZE-1:0] data_out
);

    always_ff @(posedge clock or posedge reset) begin
        if (reset) begin
            data_out <= '0;
        end else begin
            case (select)
                2'b00: data_out <= data_in;       // Load
                2'b01: data_out <= data_out << 1;  // Shift left
                2'b10: data_out <= data_out >> 1;  // Shift right
                2'b11: data_out <= data_out;       // Hold
                default: data_out <= data_out;
            endcase
        end
    end

endmodule