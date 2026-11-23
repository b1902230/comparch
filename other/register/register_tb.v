module register_tb;

    reg clk;
    reg we;

    reg [7:0] wdata;
    reg [1:0] waddress;
    reg [1:0] raddressa;
    reg [1:0] raddressb;

    wire [7:0] rdataa;
    wire [7:0] rdatab;

    register_file rf(
        .clk(clk),
        .we(we),
        .wdata(wdata),
        .waddress(waddress),
        .raddressa(raddressa),
        .raddressb(raddressb),
        .rdataa(rdataa),
        .rdatab(rdatab)
    );

    initial begin
        $dumpfile("C:/Users/B/Documents/comparch/other/register/register.vcd");
        $dumpvars(0, register_tb);

        #10
        $finish;
    end

    initial begin
        clk = 0;
    end

    always #1 clk = !clk;

    initial begin
        we = 0;
        wdata = 0;
        waddress = 0;
        raddressa = 0;
        raddressb = 0;

        #1

        we = 1;
        wdata = 0;
        waddress = 0;
        raddressa = 0;
        raddressb = 0;

        #1

        we = 0;
        wdata = 8'hf;
        waddress = 2;
        raddressa = 2;
        raddressb = 0;
    end


    /*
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
    );*/

    // initial begin
    //
    //     d = 0;
    //     rst = 0;
    //     we = 0;
    //
    //     #1
    //
    //     d = 8'hf;
    //     rst = 0;
    //     we = 1;
    //
    //     #1
    //
    //     d = 8'ha;
    //     rst = 1;
    //     we = 1;
    //
    //     #1
    //
    //     d = 8'ha;
    //     rst = 1;
    //     we = 0;
    //
    // end

endmodule
