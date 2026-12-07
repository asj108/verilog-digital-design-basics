module usr_16bit(
    input clk, reset,
    input [1:0] sel,           // Mode selection
    input [15:0] pin,          // Parallel input
    input s_in_left,           // Serial input for shift left
    input s_in_right,          // Serial input for shift right
    output reg [15:0] pout     // Parallel output
);
    always @(posedge clk or posedge reset) begin
        if (reset) 
            pout <= 16'b0;
        else begin
            case (sel)
                2'b00: pout <= pout;                            // Hold
                2'b01: pout <= {s_in_right, pout[15:1]};        // Shift Right
                2'b10: pout <= {pout[14:0], s_in_left};         // Shift Left
                2'b11: pout <= pin;                             // Parallel Load
            endcase
        end
    end
endmodule