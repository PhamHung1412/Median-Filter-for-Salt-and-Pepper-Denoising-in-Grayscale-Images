`timescale 1ns / 1ps

module tb_median_filter;

    reg clk;
    reg rst;
    reg valid_in;
    reg [7:0] p1, p2, p3, p4, p5, p6, p7, p8, p9;

    wire valid_out;
    wire [7:0] median_out;

    median_filter uut (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .valid_out(valid_out),
        .p1(p1), .p2(p2), .p3(p3),
        .p4(p4), .p5(p5), .p6(p6),
        .p7(p7), .p8(p8), .p9(p9),
        .median_out(median_out)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 0;
        valid_in = 0;
        p1 = 8'd0; p2 = 8'd0; p3 = 8'd0;
        p4 = 8'd0; p5 = 8'd0; p6 = 8'd0;
        p7 = 8'd0; p8 = 8'd0; p9 = 8'd0;

        #10 rst = 1;

        #10;
        valid_in = 1;
        p1 = 8'd15; p2 = 8'd85; p3 = 8'd22;
        p4 = 8'd43; p5 = 8'd90; p6 = 8'd10;
        p7 = 8'd55; p8 = 8'd38; p9 = 8'd70;
        
        #10;
        valid_in = 0;
        
        #20;
        valid_in = 1;
        p1 = 8'd100; p2 = 8'd120; p3 = 8'd110;
        p4 = 8'd130; p5 = 8'd150; p6 = 8'd140;
        p7 = 8'd160; p8 = 8'd180; p9 = 8'd170;
        
        #10;
        valid_in = 0;

        #50;
        $finish;
    end

endmodule