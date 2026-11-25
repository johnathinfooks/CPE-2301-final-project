`timescale 1ns / 1ps

import shared_pkg::*;

module tb_top;

// -----------------------------------------------------------------------------

logic clock = 0;
always #10 clock = ~clock;
logic reset = 0;

// -----------------------------------------------------------------------------



endmodule
