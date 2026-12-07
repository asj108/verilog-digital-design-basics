module even_parity_generator(
    input  [2:0] data_in,
    output [3:0] framed_out
);
    assign framed_out = {data_in, ^data_in};
endmodule

module even_parity_checker(
    input  [3:0] framed_in,
    output       error
);
    assign error = ^framed_in;
endmodule

module odd_parity_generator(
    input  [2:0] data_in,
    output [3:0] framed_out
);
    assign framed_out = {data_in, ~(^data_in)};
endmodule

module odd_parity_checker(
    input  [3:0] framed_in,
    output       error
);
    assign error = ~(^framed_in);
endmodule
