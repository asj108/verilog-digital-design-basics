module tb_decoder_2to4;

    // Inputs
    reg [1:0] in;
    reg en;

    // Outputs
    wire [3:0] out_dataflow;
    wire [3:0] out_behavioral;
    wire [3:0] out_structural;

    // Instantiate Dataflow
    decoder_2to4_dataflow uut_df (
        .in(in), .en(en), .out(out_dataflow)
    );

    // Instantiate Behavioral
    decoder_2to4_behavioral uut_beh (
        .in(in), .en(en), .out(out_behavioral)
    );

    // Instantiate Structural
    decoder_2to4_structural uut_str (
        .in(in), .en(en), .out(out_structural)
    );

    initial begin
        $monitor("Time=%0t | EN=%b IN=%b | Out_DF=%b Out_Beh=%b Out_Str=%b", 
                 $time, en, in, out_dataflow, out_behavioral, out_structural);
                 
        // Test Enable = 0
        en = 0; in = 2'b00; #10;
        in = 2'b10; #10;
        
        // Test Enable = 1, through all combinations
        en = 1; in = 2'b00; #10;
        en = 1; in = 2'b01; #10;
        en = 1; in = 2'b10; #10;
        en = 1; in = 2'b11; #10;
        
        $finish;
    end

endmodule