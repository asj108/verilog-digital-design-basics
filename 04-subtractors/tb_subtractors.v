module tb_subtractors;
    reg a, b, bin;
    wire d_g, b_g, d_d, b_d, d_b, b_b; // Half subtractor outputs
    wire fs_diff, fs_bout;             // Full subtractor outputs

    // Instantiate Half Subtractors
    hs_gate       u1 (a, b, d_g, b_g);
    hs_dataflow   u2 (a, b, d_d, b_d);
    hs_behavioral u3 (a, b, d_b, b_b);
    
    // Instantiate Full Subtractor
    full_subtractor u4 (a, b, bin, fs_diff, fs_bout);

    initial begin
        $display("--- Half Subtractor Test ---");
        $monitor("A=%b B=%b | Gate: D=%b B=%b | Data: D=%b B=%b | Behav: D=%b B=%b", 
                 a, b, d_g, b_g, d_d, b_d, d_b, b_b);
        a=0; b=0; #10;
        a=0; b=1; #10;
        a=1; b=0; #10;
        a=1; b=1; #10;

        $display("--- Full Subtractor Test ---");
        $monitor("A=%b B=%b Bin=%b | Diff=%b Bout=%b", a, b, bin, fs_diff, fs_bout);
        {a, b, bin} = 3'b000;
        repeat(7) begin
            #10 {a, b, bin} = {a, b, bin} + 1;
        end
        #10 $finish;
    end
endmodule