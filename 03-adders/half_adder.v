module ha_behavioral (
    input a, b,
    output reg sum, carry
);
    always @(*) begin
        sum = a ^ b;
        carry = a & b;
    end
endmodule

module ha_dataflow (
    input a, b,
    output sum, carry
);
    assign sum = a ^ b;
    assign carry = a & b;
endmodule

module ha_gate (
    input a, b,
    output sum, carry
);
    xor (sum, a, b);
    and (carry, a, b);
endmodule