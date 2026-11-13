module tb_t_flipflop;

reg clk;
reg rst;
reg t;
wire q;

// Instantiate the design
t_flipflop uut (
    .clk(clk),
    .rst(rst),
    .t(t),
    .q(q)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test stimulus
initial begin
    $monitor("Time=%0t | rst=%b | t=%b | q=%b",
              $time, rst, t, q);

    rst = 1;
    t = 0;

    #10 rst = 0;

    #10 t = 1;
    #20 t = 0;
    #20 t = 1;
    #30 t = 0;

    #20 $finish;
end

endmodule
