`timescale 1ns / 1ps

module mux4tb;
    reg [3:0] D;
    reg [1:0] S;
    wire Y;

    mux4x1_dataflow uut (
        .D(D),
        .S(S),
        .Y(Y)
    );

    initial begin

        D = 4'ha; 
        S = 2'b00; #20;
        S = 2'b01; #20;
        S = 2'b10; #20;
        S = 2'b11; #20;

 
        D = 4'hc; 
        S = 2'b00; #20;
        S = 2'b01; #20;
        S = 2'b10; #20;
        S = 2'b11; #20;

        $finish;
    end
endmodule