`timescale 1ns / 1ps

module mux4x1_gateLevel(
    input [3:0]i, input [1:0]s, output o
    );
    
    wire y0, y1, y2, y3;
    wire ns0, ns1;
    not n1(ns0, s[0]);
    not n2(ns1, s[1]);
    and a1(y0, ns1, ns0, i[0]);
    and a2(y1, ns1, s[0], i[1]);
    and a3(y2, s[1], ns0, i[2]);
    and a4(y3, s[1], s[0], i[3]);
    or (o, y0, y1, y2, y3);
    
    
endmodule
