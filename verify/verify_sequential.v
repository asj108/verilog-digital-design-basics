// Self-checking test for the sequential designs: flip-flops, universal shift register
// and serial adder. Each is driven with random inputs and compared, clock by clock,
// against a reference model.
`timescale 1ns / 1ps

module verify_sequential;
    integer errors = 0;
    integer checks = 0;
    integer cyc;

    task check(input cond, input [8*48-1:0] what);
        begin
            checks = checks + 1;
            if (!cond) begin
                errors = errors + 1;
                if (errors <= 20) $display("  MISMATCH: %0s  (cycle %0d)", what, cyc);
            end
        end
    endtask

    reg clk = 0;
    always #5 clk = ~clk;

    // ---------------- Flip-flops (negative-edge triggered, async active-high reset) ----------------
    reg rst, s, r, d, j, k, t;
    wire q_sr, q_d, q_jk, q_t;
    sr_ff u_sr (.clk(clk), .rst(rst), .s(s), .r(r), .q(q_sr));
    d_ff  u_d  (.clk(clk), .rst(rst), .d(d), .q(q_d));
    jk_ff u_jk (.clk(clk), .rst(rst), .j(j), .k(k), .q(q_jk));
    t_ff  u_t  (.clk(clk), .rst(rst), .t(t), .q(q_t));
    reg e_sr, e_d, e_jk, e_t;

    // ---------------- 16-bit universal shift register (posedge, async reset) ----------------
    reg ureset; reg [1:0] sel; reg [15:0] pin; reg sl, sr_in;
    wire [15:0] pout; reg [15:0] e_pout;
    usr_16bit u_usr (clk, ureset, sel, pin, sl, sr_in, pout);

    // ---------------- Serial adder (posedge, async reset) ----------------
    reg sreset, sa, sb;
    wire ssum, scout;
    serial_adder u_sa (clk, sreset, sa, sb, ssum, scout);
    reg [15:0] A, B; reg [16:0] got; integer bit_i, n;

    initial begin
        // ---- Flip-flops ----
        rst = 1; {s, r, d, j, k, t} = 0;
        #12; check(q_sr === 0 && q_d === 0 && q_jk === 0 && q_t === 0, "flip-flops reset to 0");
        rst = 0; e_sr = 0; e_d = 0; e_jk = 0; e_t = 0;
        for (cyc = 0; cyc < 500; cyc = cyc + 1) begin
            @(posedge clk); #1;
            {d, j, k, t} = $random;
            {s, r} = $random;
            if ({s, r} == 2'b11) {s, r} = 2'b10;        // S=R=1 is the invalid state; skip it
            @(negedge clk); #1;
            if ({s, r} == 2'b10) e_sr = 1; else if ({s, r} == 2'b01) e_sr = 0;
            e_d = d;
            case ({j, k}) 2'b10: e_jk = 1; 2'b01: e_jk = 0; 2'b11: e_jk = ~e_jk; default: ; endcase
            if (t) e_t = ~e_t;
            check(q_sr === e_sr, "SR flip-flop");
            check(q_d  === e_d,  "D flip-flop");
            check(q_jk === e_jk, "JK flip-flop");
            check(q_t  === e_t,  "T flip-flop");
        end
        rst = 1; #1; check(q_sr === 0 && q_d === 0 && q_jk === 0 && q_t === 0, "asynchronous reset");
        rst = 0;

        // ---- Universal shift register ----
        ureset = 1; sel = 0; pin = 0; sl = 0; sr_in = 0;
        #1; check(pout === 16'h0, "shift register reset");
        @(negedge clk); ureset = 0; e_pout = 0;
        for (cyc = 0; cyc < 2000; cyc = cyc + 1) begin
            sel = $random; pin = $random; sl = $random; sr_in = $random;
            @(posedge clk); #1;
            case (sel)
                2'b00: ;                                          // hold
                2'b01: e_pout = {sr_in, e_pout[15:1]};          // shift right
                2'b10: e_pout = {e_pout[14:0], sl};             // shift left
                2'b11: e_pout = pin;                              // parallel load
            endcase
            check(pout === e_pout, "universal shift register");
            @(negedge clk);
        end

        // ---- Serial adder: add random 16-bit numbers, LSB first ----
        for (n = 0; n < 300; n = n + 1) begin
            A = $random; B = $random; cyc = n;
            sreset = 1; sa = 0; sb = 0; @(negedge clk); sreset = 0;
            for (bit_i = 0; bit_i < 16; bit_i = bit_i + 1) begin
                sa = A[bit_i]; sb = B[bit_i];
                @(posedge clk); #1;
                got[bit_i] = ssum;                 // sum bit is registered: valid right after the edge
                @(negedge clk);
            end
            sa = 0; sb = 0;
            @(posedge clk); #1;
            got[16] = scout;                       // final carry appears one clock after the last bit
            check(got === A + B, "serial adder (16-bit sum + carry)");
            @(negedge clk);
        end

        $display("verify_sequential: %0d checks, %0d errors", checks, errors);
        if (errors == 0) $display("RESULT: PASS"); else $display("RESULT: FAIL");
        $finish;
    end
endmodule
