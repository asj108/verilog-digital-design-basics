module tb_usr_16bit;
    reg clk, reset;
    reg [1:0] sel;
    reg [15:0] pin;
    reg s_in_left, s_in_right;
    wire [15:0] pout;

    usr_16bit uut (clk, reset, sel, pin, s_in_left, s_in_right, pout);

    always #5 clk = ~clk;

    initial begin
        clk = 0; reset = 1; 
        s_in_left = 1; s_in_right = 0;
        #10 reset = 0;
        
        sel = 2'b11; pin = 16'hAAAA; #10; // Load AAAA
        sel = 2'b10; #10;                 // Shift Left (inserts 1)
        sel = 2'b01; #10;                 // Shift Right (inserts 0)
        sel = 2'b00; #10;                 // Hold value
        
        $finish;
    end
endmodule