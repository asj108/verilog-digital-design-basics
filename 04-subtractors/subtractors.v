// 1. Gate Level
module hs_gate (input a, b, output diff, borr);
    wire not_a;
    xor (diff, a, b);
    not (not_a, a);
    and (borr, not_a, b);
endmodule

// 2. Dataflow
module hs_dataflow (input a, b, output diff, borr);
    assign diff = a ^ b;
    assign borr = ~a & b;
endmodule

// 3. Behavioral
module hs_behavioral (input a, b, output reg diff, output reg borr);
    always @(*) begin
        diff = a ^ b;
        borr = ~a & b;
    end
endmodule

// Full Subtractor utilizing two Half Subtractors
module full_subtractor (input a, b, bin, output diff, bout);
    wire d1, b1, b2;
    
    // Instantiating the dataflow half subtractor twice
    hs_dataflow HS1 (.a(a), .b(b), .diff(d1), .borr(b1));
    hs_dataflow HS2 (.a(d1), .b(bin), .diff(diff), .borr(b2));
    
    // Final borrow out is the OR of the two half subtractor borrows
    or (bout, b1, b2);
endmodule