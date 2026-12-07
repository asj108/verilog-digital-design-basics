module tb_full_adder;
    reg a, b, cin;
    wire sum_b, cout_b, sum_d, cout_d, sum_g, cout_g;

    fa_behavioral u1 (a, b, cin, sum_b, cout_b);
    fa_dataflow u2 (a, b, cin, sum_d, cout_d);
    fa_gate u3 (a, b, cin, sum_g, cout_g);

    initial begin
        a = 0; b = 0; cin = 0; #10;
        a = 0; b = 0; cin = 1; #10;
        a = 0; b = 1; cin = 0; #10;
        a = 0; b = 1; cin = 1; #10;
        a = 1; b = 0; cin = 0; #10;
        a = 1; b = 0; cin = 1; #10;
        a = 1; b = 1; cin = 0; #10;
        a = 1; b = 1; cin = 1; #10;
        $finish;
    end
endmodule