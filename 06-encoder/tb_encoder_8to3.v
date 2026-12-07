module tb_encoder;
    reg [7:0] d;
    wire [2:0] y_gate, y_data, y_behav;
    integer i;

    encoder_gate       u1 (d, y_gate);
    encoder_dataflow   u2 (d, y_data);
    encoder_behavioral u3 (d, y_behav);

    initial begin
        $monitor("D = %b | Gate Y = %b | Data Y = %b | Behav Y = %b", 
                 d, y_gate, y_data, y_behav);
        // Test one-hot conditions
        for (i = 0; i < 8; i = i + 1) begin
            d = 8'b00000001 << i; 
            #10;
        end
        $finish;
    end
endmodule