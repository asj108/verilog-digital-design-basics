`timescale 1ns / 1ps

module tb_mux8;
    reg [7:0] D;
    reg [2:0] S;
    reg EN;
    wire Y;

    mux8 uut (
        .D(D),
        .S(S),
        .EN(EN),
        .Y(Y)
    );

    initial begin

        D = 8'haa; 
        S = 3'b000;
        EN = 1'b0;
        #10;
        EN = 1'b1; 
        S = 3'b001; 
        
        #10; 
        S = 3'b010; 
        
        #10; 
        S = 3'b011; 
        
        #10; 
        S = 3'b100; 
        
        #10;
        S = 3'b101; 
        
        #10;
        S = 3'b110; 
        
        #10; 
        S = 3'b111; 
        
        #10; 
        EN = 1'b0; 
        
        #20;
        $finish;
    end
endmodule