module mux2x1(
    input [1:0] D,
    input S,
    output Y
);
    assign Y = (~S & D[0]) | (S & D[1]);
endmodule