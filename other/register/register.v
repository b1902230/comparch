module register(input clk, input rst, input we, input [7:0] d, output reg [7:0] q);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q <= 0;
        end
        else if (we) begin
            q <= d;
        end
    end

endmodule

// READING IS COMBINATIONAL, WRITING IS CLOCKED
module register_file(input clk, input we, input [7:0] wdata, input [1:0] waddress, input [1:0] raddressa, input [1:0] raddressb, output reg [7:0] rdataa, output reg [7:0] rdatab);

    reg [7:0] registers [3:0];

    always @(posedge clk) begin
        if (we) begin
            registers[waddress] <= wdata;
        end
    end

    always @(*) rdataa = registers[raddressa];
    always @(*) rdatab = registers[raddressb];

endmodule
