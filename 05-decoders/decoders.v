// ==========================================
// 1. 2-to-4 Decoder (3 Modeling Styles)
// ==========================================

// 1.1 Dataflow Modeling
module decoder_2to4_dataflow (
    input  [1:0] in,
    input        en,
    output [3:0] out
);
    assign out[0] = en & (~in[1] & ~in[0]);
    assign out[1] = en & (~in[1] &  in[0]);
    assign out[2] = en & ( in[1] & ~in[0]);
    assign out[3] = en & ( in[1] &  in[0]);
endmodule

// 1.2 Behavioral Modeling
module decoder_2to4_behavioral (
    input      [1:0] in,
    input            en,
    output reg [3:0] out
);
    always @(*) begin
        if (!en)
            out = 4'b0000;
        else
            out = 4'b0001 << in;
    end
endmodule

// 1.3 Structural Modeling
module decoder_2to4_structural (
    input  [1:0] in,
    input        en,
    output [3:0] out
);
    wire not_in0, not_in1;

    not (not_in0, in[0]);
    not (not_in1, in[1]);

    and (out[0], en, not_in1, not_in0);
    and (out[1], en, not_in1, in[0]);
    and (out[2], en, in[1],   not_in0);
    and (out[3], en, in[1],   in[0]);
endmodule

// ==========================================
// 2. 3-to-8 Decoder (3 Modeling Styles)
// ==========================================

// 2.1 Dataflow Modeling
module decoder_3to8_dataflow (
    input  [2:0] in,
    input        en,
    output [7:0] out
);
    assign out[0] = en & (~in[2] & ~in[1] & ~in[0]);
    assign out[1] = en & (~in[2] & ~in[1] &  in[0]);
    assign out[2] = en & (~in[2] &  in[1] & ~in[0]);
    assign out[3] = en & (~in[2] &  in[1] &  in[0]);
    assign out[4] = en & ( in[2] & ~in[1] & ~in[0]);
    assign out[5] = en & ( in[2] & ~in[1] &  in[0]);
    assign out[6] = en & ( in[2] &  in[1] & ~in[0]);
    assign out[7] = en & ( in[2] &  in[1] &  in[0]);
endmodule

// 2.2 Behavioral Modeling
module decoder_3to8_behavioral (
    input      [2:0] in,
    input            en,
    output reg [7:0] out
);
    always @(*) begin
        if (!en)
            out = 8'h00;
        else begin
            case (in)
                3'b000: out = 8'b00000001;
                3'b001: out = 8'b00000010;
                3'b010: out = 8'b00000100;
                3'b011: out = 8'b00001000;
                3'b100: out = 8'b00010000;
                3'b101: out = 8'b00100000;
                3'b110: out = 8'b01000000;
                3'b111: out = 8'b10000000;
                default: out = 8'h00;
            endcase
        end
    end
endmodule

// 2.3 Structural Modeling
module decoder_3to8_structural (
    input  [2:0] in,
    input        en,
    output [7:0] out
);
    wire not_in0, not_in1, not_in2;

    not (not_in0, in[0]);
    not (not_in1, in[1]);
    not (not_in2, in[2]);

    and (out[0], en, not_in2, not_in1, not_in0);
    and (out[1], en, not_in2, not_in1, in[0]);
    and (out[2], en, not_in2, in[1],   not_in0);
    and (out[3], en, not_in2, in[1],   in[0]);
    and (out[4], en, in[2],   not_in1, not_in0);
    and (out[5], en, in[2],   not_in1, in[0]);
    and (out[6], en, in[2],   in[1],   not_in0);
    and (out[7], en, in[2],   in[1],   in[0]);
endmodule

// ==========================================
// 3. 3-to-8 Decoder Using Two 2-to-4 Decoders
// ==========================================

module decoder_3to8_hierarchical (
    input  [2:0] in,
    input        en,
    output [7:0] out
);
    wire en_lower, en_upper;

    assign en_lower = en & (~in[2]);
    assign en_upper = en & in[2];

    // Instantiating the Dataflow 2-to-4 decoder module created earlier
    decoder_2to4_dataflow dec0 (
        .in (in[1:0]),
        .en (en_lower),
        .out(out[3:0])
    );

    decoder_2to4_dataflow dec1 (
        .in (in[1:0]),
        .en (en_upper),
        .out(out[7:4])
    );
endmodule