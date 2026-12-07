// 1. Gate Level
module encoder_gate (input [7:0] d, output [2:0] y);
    or (y[0], d[1], d[3], d[5], d[7]);
    or (y[1], d[2], d[3], d[6], d[7]);
    or (y[2], d[4], d[5], d[6], d[7]);
endmodule

// 2. Dataflow
module encoder_dataflow (input [7:0] d, output [2:0] y);
    assign y[0] = d[1] | d[3] | d[5] | d[7];
    assign y[1] = d[2] | d[3] | d[6] | d[7];
    assign y[2] = d[4] | d[5] | d[6] | d[7];
endmodule

// 3. Behavioral (Using case statement)
module encoder_behavioral (input [7:0] d, output reg [2:0] y);
    always @(*) begin
        case (d)
            8'b00000010: y = 3'd1;
            8'b00000100: y = 3'd2;
            8'b00001000: y = 3'd3;
            8'b00010000: y = 3'd4;
            8'b00100000: y = 3'd5;
            8'b01000000: y = 3'd6;
            8'b10000000: y = 3'd7;
            default:     y = 3'd0; // Covers 8'b00000001 and all-zeros
        endcase
    end
endmodule