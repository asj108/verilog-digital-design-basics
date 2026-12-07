`timescale 1ns / 1ps

module tb_ffs;
    reg clk, rst, s, r, d, j, k, t;
    wire q_sr, q_d, q_jk, q_t;

    // Instantiate all flip-flops
    sr_ff u_sr (.clk(clk), .rst(rst), .s(s), .r(r), .q(q_sr));
    d_ff  u_d  (.clk(clk), .rst(rst), .d(d), .q(q_d));
    jk_ff u_jk (.clk(clk), .rst(rst), .j(j), .k(k), .q(q_jk));
    t_ff  u_t  (.clk(clk), .rst(rst), .t(t), .q(q_t));

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        // Monitor changes
        $monitor("Time=%0t | rst=%b | SR=%b%b D=%b JK=%b%b T=%b || Q_SR=%b Q_D=%b Q_JK=%b Q_T=%b", 
                 $time, rst, s, r, d, j, k, t, q_sr, q_d, q_jk, q_t);
        
        // Initialize and Reset
        clk = 0; rst = 1; 
        s = 0; r = 0; d = 0; j = 0; k = 0; t = 0;
        
        // Stimulus applied before the negative edges (which occur at t=10, 20, 30...)
        #7  rst = 0; s = 1; r = 0; d = 1; j = 1; k = 0; t = 1; // Test Sets and Toggles
        #10          s = 0; r = 1; d = 0; j = 1; k = 1; t = 1; // Test Resets and Toggles
        #10          s = 0; r = 0; d = 1; j = 0; k = 1; t = 0; // Test Holds
        #10          s = 1; r = 1; d = 0; j = 0; k = 0; t = 1; // Test SR invalid / others
        #10 $finish;
    end
endmodule