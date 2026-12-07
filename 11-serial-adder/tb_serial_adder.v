module tb_serial_adder;
    reg clk, reset, a, b;
    wire sum, cout;

    serial_adder uut (clk, reset, a, b, sum, cout);

    always #5 clk = ~clk; // 10ns clock period

    initial begin
        clk = 0; reset = 1; a = 0; b = 0;
        #10 reset = 0;
        
        // Adding 11 (1011) and 2 (0010) bit-by-bit (LSB first)
        a=1; b=0; #10; // Bit 0
        a=1; b=1; #10; // Bit 1
        a=0; b=0; #10; // Bit 2
        a=1; b=0; #10; // Bit 3
        
        $finish;
    end
endmodule