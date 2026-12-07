module mux8 (
    input [7:0] D,
    input [2:0] S,
    input EN,
    output Y
);

    wire w0, w1, mux_out;


    mux4x1_dataflow m1 (
        .D(D[3:0]),
        .S(S[1:0]),
        .Y(w0)
    );


    mux4x1_dataflow m2 (
        .D(D[7:4]),
        .S(S[1:0]),
        .Y(w1)
    );


    mux2x1 m3 (
        .D({w1, w0}),
        .S(S[2]),
        .Y(mux_out)
    );


    assign Y = mux_out & EN;

endmodule