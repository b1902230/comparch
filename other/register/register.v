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


module register_file(input clk,input rst, input we, input [7:0] wdata, input [1:0] waddress);

    reg [7:0] da;
    wire [7:0] qa;

    register ra(
        .clk(clk),
        .rst(rst),
        .we(we),
        .d(da),
        .q(qa)
    );

    reg [7:0] db;
    wire [7:0] qb;

    register rb(
        .clk(clk),
        .rst(rst),
        .we(we),
        .d(db),
        .q(qb)
    );

    reg [7:0] dc;
    wire [7:0] qc;

    register rc(
        .clk(clk),
        .rst(rst),
        .we(we),
        .d(dc),
        .q(qc)
    );

    reg [7:0] dd;
    wire [7:0] qd;

    register rd(
        .clk(clk),
        .rst(rst),
        .we(we),
        .d(dd),
        .q(qd)
    );

    always @(posedge clk) begin
        if (we) begin
            case (waddress)
                2'd0: begin

                end
                2'd1: begin
                end
                2'd2: begin
                end
                2'd3: begin
                end
            endcase
        end
    end

endmodule
