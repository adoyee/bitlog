// Verilog Module Template
// ---------------------------------------------------------------
// Module : <module_name>
// Description :
// Author  :
// Date    :
// ---------------------------------------------------------------

`timescale 1ns / 1ps

module <module_name> (
    input  wire        clk,
    input  wire        rst_n,
    // --- ports ---
    input  wire        i_data,
    output reg         o_data
);

// ---------------------------------------------------------------
// Internal signals
// ---------------------------------------------------------------


// ---------------------------------------------------------------
// Logic
// ---------------------------------------------------------------
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        o_data <= 1'b0;
    end else begin
        o_data <= i_data;
    end
end

endmodule
