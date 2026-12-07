//-------------------------------------------------------
module sr_ff (input clk, rst, s, r, output reg q);
    always @(negedge clk or posedge rst) begin
        if (rst) q <= 0;
        else case ({s, r})
            2'b10: q <= 1;
            2'b01: q <= 0;
            2'b11: q <= 1'bx; // Invalid state
        endcase
    end
endmodule

// ---------------------------------------------------------
// D Flip-Flop (Negative Edge)
// ---------------------------------------------------------
module d_ff (input clk, rst, d, output reg q);
    always @(negedge clk or posedge rst) begin
        if (rst) q <= 0;
        else     q <= d;
    end
endmodule

// ---------------------------------------------------------
// JK Flip-Flop (Negative Edge)
// ---------------------------------------------------------
module jk_ff (input clk, rst, j, k, output reg q);
    always @(negedge clk or posedge rst) begin
        if (rst) q <= 0;
        else case ({j, k})
            2'b10: q <= 1;
            2'b01: q <= 0;
            2'b11: q <= ~q;   // Toggle
        endcase
    end
endmodule

// ---------------------------------------------------------
// T Flip-Flop (Negative Edge)
// ---------------------------------------------------------
module t_ff (input clk, rst, t, output reg q);
    always @(negedge clk or posedge rst) begin
        if (rst) q <= 0;
        else if (t) q <= ~q;  // Toggle
    end
endmodule