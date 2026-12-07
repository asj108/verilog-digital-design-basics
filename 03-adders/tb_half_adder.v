module tb_half_adder;
    reg a, b;
    wire sum_b, carry_b, sum_d, carry_d, sum_g, carry_g;

    ha_behavioral u1 (a, b, sum_b, carry_b);
    ha_dataflow u2 (a, b, sum_d, carry_d);
    ha_gate u3 (a, b, sum_g, carry_g);

    initial begin
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;
        $finish;
    end
endmodule