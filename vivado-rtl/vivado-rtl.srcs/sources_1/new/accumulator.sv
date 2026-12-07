`timescale 1ns / 1ps

module accumulator #(
    parameter int unsigned SIZE = 16
) (
    input  logic            clock,
    input  logic            reset,
    input  logic            clear,
    input  logic            load,
    input  logic [SIZE-1:0] data_in,
    output logic [SIZE-1:0] data_out
);

    always_ff @(posedge clock or posedge reset) begin
        if (reset) begin
            data_out <= '0;
        end else if (clear) begin
            data_out <= '0;
        end else if (load) begin
            data_out <= data_out + data_in;
        end
    end

endmodule