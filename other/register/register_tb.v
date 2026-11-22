module register_tb;

    reg [7:0] d;
    reg clk;
    reg we;
    reg rst;

    wire [7:0] q;

    register r(
        .d(d),
        .clk(clk),
        .we(we),
        .rst(rst),
        .q(q)
    );

    initial begin
        $dumpfile("C:/Users/B/Documents/comparch/other/register/register.vcd");
        $dumpvars(0, register_tb);
    end

    initial begin
        clk = 0;

    end

    always #1 clk = !clk;

    initial begin

        d = 0;
        rst = 0;
        we = 0;

        #1

        d = 8'hf;
        rst = 0;
        we = 1;

        #1

        d = 8'ha;
        rst = 1;
        we = 1;

        #1

        d = 8'ha;
        rst = 1;
        we = 0;

    end

endmodule
