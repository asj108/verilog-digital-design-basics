module mag_comp_2bit_gate (
    input [1:0] a, b,
    output gt, eq, lt
);
    wire not_a1, not_a0, not_b1, not_b0;
    wire x1, x0;
    wire gt1, gt2, lt1, lt2;

    // 1. Inverters
    not (not_a1, a[1]);
    not (not_a0, a[0]);
    not (not_b1, b[1]);
    not (not_b0, b[0]);

    // 2. XNOR gates for bit-wise equality
    xnor (x1, a[1], b[1]);
    xnor (x0, a[0], b[0]);

    // 3. A == B (Eq)
    and (eq, x1, x0);

    // 4. A > B (Gt)
    and (gt1, a[1], not_b1);
    and (gt2, x1, a[0], not_b0);
    or  (gt, gt1, gt2);

    // 5. A < B (Lt)
    and (lt1, not_a1, b[1]);
    and (lt2, x1, not_a0, b[0]);
    or  (lt, lt1, lt2);

endmodule