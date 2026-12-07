module gates_testbench;
    reg a;           // Testbench input a
    reg b;           // Testbench input b
    wire y_and; wire y_or; wire y_not; wire y_nor; wire y_nand; wire y_xor; wire y_xnor;         // Output from DUT (Device Under Test)
    // Instantiate the AND gate
all_logic_gates dut (
        .a(a),
        .b(b),
        .y_and(y_and),
        .y_or(y_or),
        .y_not(y_not),
        .y_nand(y_nand),
        .y_nor(y_nor),
        .y_xor(y_xor),
        .y_xnor(y_xnor)
    );
   // 3. Apply the input stimulus
    initial begin
        // $monitor prints to the Vivado Tcl Console automatically whenever a variable changes
        $monitor("Time=%0t | a=%b b=%b | AND=%b OR=%b NOT(a)=%b NAND=%b NOR=%b XOR=%b XNOR=%b", 
                 $time, a, b, y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor);

        // Truth table inputs with a 10 nanosecond delay (#10) between each step
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        // End the simulation
        $finish; 
    end
endmodule