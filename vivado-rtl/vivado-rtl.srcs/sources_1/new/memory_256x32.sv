`timescale 1ns / 1ps

module memory_256x32 (
    input  logic       clock,
    input  logic       reset,
    input  logic       write_enable,
    input  logic       read_enable,
    input  logic [9:0] address,
    input  logic [7:0] data_i,
    output logic [7:0] data_o
);

    // 1024 bytes = 256 words of 32 bits.
    (* ram_style = "block" *)
    logic [7:0] memory [0:1023];

    always_ff @(posedge clock) begin
        if (reset) begin
            // Reset the output, leaving stored data intact.
            data_o <= '0;
        end
        else if (write_enable) begin
            memory[address] <= data_i;
        end
        else if (read_enable) begin
            data_o <= memory[address];
        end
    end

endmodule : memory_256x32