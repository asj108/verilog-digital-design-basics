module tb_mag_comp;
    reg [1:0] a, b;
    wire gt, eq, lt;
    integer i, j;

    mag_comp_2bit_gate uut (a, b, gt, eq, lt);

    initial begin
        $monitor("A=%b B=%b | A>B:%b | A==B:%b | A<B:%b", a, b, gt, eq, lt);
        // Exhaustive testing of all 16 possible combinations
        for (i = 0; i < 4; i = i + 1) begin
            for (j = 0; j < 4; j = j + 1) begin
                a = i; 
                b = j; 
                #10;
            end
        end
        $finish;
    end
endmodule