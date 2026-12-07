module serial_adder(
    input clk, reset, a, b,
    output reg sum,
    output reg cout
);
    reg carry_ff;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            carry_ff <= 0;
            sum <= 0;
            cout <= 0;
        end else begin
            sum <= a ^ b ^ carry_ff; // Full Adder Sum
            carry_ff <= (a & b) | (b & carry_ff) | (a & carry_ff); // Full Adder Carry
            cout <= carry_ff;
        end
    end
endmodule