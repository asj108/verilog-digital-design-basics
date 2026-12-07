// Exhaustive self-checking test for every combinational design in this repo.
// Each design is compared against a simple reference model for every possible input.
`timescale 1ns / 1ps

module verify_combinational;
    integer errors = 0;
    integer checks = 0;
    integer i, j;

    task check(input cond, input [8*48-1:0] what);
        begin
            checks = checks + 1;
            if (!cond) begin
                errors = errors + 1;
                if (errors <= 20) $display("  MISMATCH: %0s  (i=%0d j=%0d)", what, i, j);
            end
        end
    endtask

    // ---------------- Logic gates ----------------
    reg ga, gb;
    wire y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor;
    all_logic_gates u_gates (.a(ga), .b(gb), .y_and(y_and), .y_or(y_or), .y_not(y_not),
                         .y_nand(y_nand), .y_nor(y_nor), .y_xor(y_xor), .y_xnor(y_xnor));

    // ---------------- Multiplexers ----------------
    reg  [1:0] m2d;  reg m2s;          wire m2y;
    reg  [3:0] m4d;  reg [1:0] m4s;    wire m4y_beh, m4y_df, m4y_gate;
    reg  [7:0] m8d;  reg [2:0] m8s;    reg m8en; wire m8y;
    mux2x1             u_m2  (.D(m2d), .S(m2s), .Y(m2y));
    mux4x1             u_m4b (.D(m4d), .S(m4s), .Y(m4y_beh));
    mux4x1_dataflow    u_m4d (.D(m4d), .S(m4s), .Y(m4y_df));
    mux4x1_gateLevel   u_m4g (.i(m4d), .s(m4s), .o(m4y_gate));
    mux8               u_m8  (.D(m8d), .S(m8s), .EN(m8en), .Y(m8y));

    // ---------------- Adders ----------------
    reg aa, ab, acin;
    wire ha_s_b, ha_c_b, ha_s_d, ha_c_d, ha_s_g, ha_c_g;
    wire fa_s_b, fa_c_b, fa_s_d, fa_c_d, fa_s_g, fa_c_g;
    ha_behavioral u_hab (aa, ab, ha_s_b, ha_c_b);
    ha_dataflow   u_had (aa, ab, ha_s_d, ha_c_d);
    ha_gate       u_hag (aa, ab, ha_s_g, ha_c_g);
    fa_behavioral u_fab (aa, ab, acin, fa_s_b, fa_c_b);
    fa_dataflow   u_fad (aa, ab, acin, fa_s_d, fa_c_d);
    fa_gate       u_fag (aa, ab, acin, fa_s_g, fa_c_g);

    // ---------------- Subtractors ----------------
    wire hs_d_g, hs_b_g, hs_d_d, hs_b_d, hs_d_b, hs_b_b, fs_d, fs_b;
    hs_gate         u_hsg (aa, ab, hs_d_g, hs_b_g);
    hs_dataflow     u_hsd (aa, ab, hs_d_d, hs_b_d);
    hs_behavioral   u_hsb (aa, ab, hs_d_b, hs_b_b);
    full_subtractor u_fs  (aa, ab, acin, fs_d, fs_b);

    // ---------------- Decoders ----------------
    reg [1:0] d2in; reg [2:0] d3in; reg den;
    wire [3:0] d2_df, d2_beh, d2_str;
    wire [7:0] d3_df, d3_beh, d3_str, d3_hier;
    decoder_2to4_dataflow     u_d2df (.in(d2in), .en(den), .out(d2_df));
    decoder_2to4_behavioral   u_d2bh (.in(d2in), .en(den), .out(d2_beh));
    decoder_2to4_structural   u_d2st (.in(d2in), .en(den), .out(d2_str));
    decoder_3to8_dataflow     u_d3df (.in(d3in), .en(den), .out(d3_df));
    decoder_3to8_behavioral   u_d3bh (.in(d3in), .en(den), .out(d3_beh));
    decoder_3to8_structural   u_d3st (.in(d3in), .en(den), .out(d3_str));
    decoder_3to8_hierarchical u_d3hi (.in(d3in), .en(den), .out(d3_hier));

    // ---------------- Encoder (8-to-3, one-hot input) ----------------
    reg [7:0] ed; wire [2:0] ey_g, ey_d, ey_b;
    encoder_gate       u_eg (ed, ey_g);
    encoder_dataflow   u_ed (ed, ey_d);
    encoder_behavioral u_eb (ed, ey_b);

    // ---------------- 2-bit magnitude comparator ----------------
    reg [1:0] ca, cb; wire c_gt, c_eq, c_lt;
    mag_comp_2bit_gate u_cmp (ca, cb, c_gt, c_eq, c_lt);

    // ---------------- Parity ----------------
    reg [2:0] pd; reg [3:0] pf;
    wire [3:0] pe_frame, po_frame; wire pe_err, po_err, pe_ok, po_ok;
    even_parity_generator u_peg (.data_in(pd), .framed_out(pe_frame));
    odd_parity_generator  u_pog (.data_in(pd), .framed_out(po_frame));
    even_parity_checker   u_pec (.framed_in(pf), .error(pe_err));
    odd_parity_checker    u_poc (.framed_in(pf), .error(po_err));
    even_parity_checker   u_pec2 (.framed_in(pe_frame), .error(pe_ok));  // generator -> checker loop
    odd_parity_checker    u_poc2 (.framed_in(po_frame), .error(po_ok));

    initial begin
        // Logic gates: 4 combinations
        for (i = 0; i < 4; i = i + 1) begin
            {ga, gb} = i; #1;
            check(y_and == (ga & gb) && y_or == (ga | gb) && y_not == ~ga && y_nand == ~(ga & gb) &&
                  y_nor == ~(ga | gb) && y_xor == (ga ^ gb) && y_xnor == ~(ga ^ gb), "logic gates");
        end

        // Multiplexers: every data/select combination
        for (i = 0; i < 8; i = i + 1) begin {m2d, m2s} = i; #1; check(m2y == m2d[m2s], "mux2x1"); end
        for (i = 0; i < 64; i = i + 1) begin
            {m4d, m4s} = i; #1;
            check(m4y_beh == m4d[m4s], "mux4x1 (behavioral)");
            check(m4y_df == m4d[m4s], "mux4x1 (dataflow)");
            check(m4y_gate == m4d[m4s], "mux4x1 (gate level)");
        end
        for (i = 0; i < 4096; i = i + 1) begin
            {m8en, m8d, m8s} = i; #1;
            check(m8y == (m8en & m8d[m8s]), "mux8 (with enable)");
        end

        // Half/full adders and subtractors: 8 combinations
        for (i = 0; i < 8; i = i + 1) begin
            {aa, ab, acin} = i; #1;
            check({ha_c_b, ha_s_b} == aa + ab && {ha_c_d, ha_s_d} == aa + ab && {ha_c_g, ha_s_g} == aa + ab, "half adders");
            check({fa_c_b, fa_s_b} == aa + ab + acin, "full adder (behavioral)");
            check({fa_c_d, fa_s_d} == aa + ab + acin, "full adder (dataflow)");
            check({fa_c_g, fa_s_g} == aa + ab + acin, "full adder (gate level)");
            // a - b: diff = a^b, borrow = 1 when a < b
            check(hs_d_g == (aa ^ ab) && hs_b_g == (!aa && ab), "half subtractor (gate)");
            check(hs_d_d == (aa ^ ab) && hs_b_d == (!aa && ab), "half subtractor (dataflow)");
            check(hs_d_b == (aa ^ ab) && hs_b_b == (!aa && ab), "half subtractor (behavioral)");
            // a - b - bin: {borrow, diff} as a 2-bit two's-complement result
            check({fs_b, fs_d} == ((aa - ab - acin) & 2'b11), "full subtractor");
        end

        // Decoders: all inputs, enable on and off
        for (i = 0; i < 8; i = i + 1) begin
            {den, d2in} = i; #1;
            check(d2_df == (den ? 4'b1 << d2in : 4'b0), "decoder 2-to-4 (dataflow)");
            check(d2_beh == (den ? 4'b1 << d2in : 4'b0), "decoder 2-to-4 (behavioral)");
            check(d2_str == (den ? 4'b1 << d2in : 4'b0), "decoder 2-to-4 (structural)");
        end
        for (i = 0; i < 16; i = i + 1) begin
            {den, d3in} = i; #1;
            check(d3_df == (den ? 8'b1 << d3in : 8'b0), "decoder 3-to-8 (dataflow)");
            check(d3_beh == (den ? 8'b1 << d3in : 8'b0), "decoder 3-to-8 (behavioral)");
            check(d3_str == (den ? 8'b1 << d3in : 8'b0), "decoder 3-to-8 (structural)");
            check(d3_hier == (den ? 8'b1 << d3in : 8'b0), "decoder 3-to-8 (hierarchical)");
        end

        // Encoder: every valid one-hot input
        for (i = 0; i < 8; i = i + 1) begin
            ed = 8'b1 << i; #1;
            check(ey_g == i && ey_d == i && ey_b == i, "8-to-3 encoder");
        end

        // Comparator: all 16 pairs
        for (i = 0; i < 4; i = i + 1) for (j = 0; j < 4; j = j + 1) begin
            ca = i; cb = j; #1;
            check(c_gt == (i > j) && c_eq == (i == j) && c_lt == (i < j), "2-bit magnitude comparator");
        end

        // Parity: generators, checkers, and generator->checker round trip
        for (i = 0; i < 8; i = i + 1) begin
            pd = i; #1;
            check(pe_frame[3:1] == pd && ^pe_frame == 1'b0 && pe_ok == 1'b0, "even parity generator");
            check(po_frame[3:1] == pd && ^po_frame == 1'b1 && po_ok == 1'b0, "odd parity generator");
        end
        for (i = 0; i < 16; i = i + 1) begin
            pf = i; #1;
            check(pe_err == (^pf), "even parity checker");
            check(po_err == ~(^pf), "odd parity checker");
        end

        $display("verify_combinational: %0d checks, %0d errors", checks, errors);
        if (errors == 0) $display("RESULT: PASS"); else $display("RESULT: FAIL");
        $finish;
    end
endmodule
