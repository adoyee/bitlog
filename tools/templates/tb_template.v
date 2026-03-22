// Testbench Template
// ---------------------------------------------------------------
// Module : tb_<module_name>
// DUT    : <module_name>
// ---------------------------------------------------------------

`timescale 1ns / 1ps

module tb_<module_name>;

// ---------------------------------------------------------------
// DUT I/O
// ---------------------------------------------------------------
reg        clk;
reg        rst_n;
reg        i_data;
wire       o_data;

// ---------------------------------------------------------------
// DUT instantiation
// ---------------------------------------------------------------
<module_name> u_dut (
    .clk    (clk),
    .rst_n  (rst_n),
    .i_data (i_data),
    .o_data (o_data)
);

// ---------------------------------------------------------------
// Clock generation  (period = 10 ns → 100 MHz)
// ---------------------------------------------------------------
initial clk = 0;
always #5 clk = ~clk;

// ---------------------------------------------------------------
// Dump waveform
// ---------------------------------------------------------------
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_<module_name>);
end

// ---------------------------------------------------------------
// Stimulus
// ---------------------------------------------------------------
initial begin
    rst_n  = 0;
    i_data = 0;
    #20;
    rst_n  = 1;

    // --- test vectors ---
    @(posedge clk); i_data = 1;
    @(posedge clk); i_data = 0;
    @(posedge clk);

    #20;
    $display("Simulation done.");
    $finish;
end

endmodule
