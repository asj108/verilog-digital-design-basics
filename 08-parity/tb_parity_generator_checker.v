module tb_parity();
    reg  [2:0] t_data;
    reg  [3:0] injected_eve;
    reg  [3:0] injected_odd;
    
    wire [3:0] even_frame;
    wire       even_err;
    wire [3:0] odd_frame;
    wire       odd_err;

    even_parity_generator gen_even (
        .data_in(t_data),
        .framed_out(even_frame)
    );

    even_parity_checker chk_even (
        .framed_in(injected_eve),
        .error(even_err)
    );

    odd_parity_generator gen_odd (
        .data_in(t_data),
        .framed_out(odd_frame)
    );

    odd_parity_checker chk_odd (
        .framed_in(injected_odd),
        .error(odd_err)
    );

    initial begin
        t_data = 3'h5; injected_eve = 4'ha; injected_odd = 4'h4; #5;
        t_data = 3'h0; injected_eve = 4'h6; injected_odd = 4'h1; #5;
        t_data = 3'h2; injected_eve = 4'h5; injected_odd = 4'h7; #5;
        t_data = 3'h3; injected_eve = 4'h6; injected_odd = 4'hb; #5;
        t_data = 3'h3; injected_eve = 4'h7; injected_odd = 4'h6; #5;
        $finish;
    end
endmodule