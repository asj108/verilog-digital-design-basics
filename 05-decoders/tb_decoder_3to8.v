module tb_decoder_3to8;

    // Inputs
    reg [2:0] in;
    reg en;

    // Outputs
    wire [7:0] out_dataflow;
    wire [7:0] out_behavioral;
    wire [7:0] out_structural;
    wire [7:0] out_hierarchical;

    // Instantiate Dataflow
    decoder_3to8_dataflow uut_df (
        .in(in), .en(en), .out(out_dataflow)
    );

    // Instantiate Behavioral
    decoder_3to8_behavioral uut_beh (
        .in(in), .en(en), .out(out_behavioral)
    );

    // Instantiate Structural
    decoder_3to8_structural uut_str (
        .in(in), .en(en), .out(out_structural)
    );

    // Instantiate Hierarchical
    decoder_3to8_hierarchical uut_hier (
        .in(in), .en(en), .out(out_hierarchical)
    );

    initial begin
        $monitor("Time=%0t | EN=%b IN=%b | DF=%b Beh=%b Str=%b Hier=%b", 
                 $time, en, in, out_dataflow, out_behavioral, out_structural, out_hierarchical);

        // Test Enable = 0
        en = 0; in = 3'b000; #10;
        in = 3'b111; #10;
        
        // Test Enable = 1, through all combinations
        en = 1; in = 3'b000; #10;
        en = 1; in = 3'b001; #10;
        en = 1; in = 3'b010; #10;
        en = 1; in = 3'b011; #10;
        en = 1; in = 3'b100; #10;
        en = 1; in = 3'b101; #10;
        en = 1; in = 3'b110; #10;
        en = 1; in = 3'b111; #10;

        $finish;
    end

endmodule