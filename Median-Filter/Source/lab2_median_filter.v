module lab2_median_filter(
    input clk, rst, valid_in,
    input [7:0] pixel_in,
    output valid_out,      
    output [7:0] pixel_out
);
    parameter WIDTH = 430;
    parameter HEIGHT = 554;
    localparam TOTAL = WIDTH * HEIGHT;

    wire [7:0] p1, p2, p3, p4, p5, p6, p7, p8, p9;
    wire v_matrix;

    matrix33_1 a (
        .clk(clk), .rst(rst), .valid_in(valid_in), .pixel_in(pixel_in),
        .p00(p1), .p01(p2), .p02(p3),
        .p10(p4), .p11(p5), .p12(p6),
        .p20(p7), .p21(p8), .p22(p9),
        .valid_out(v_matrix)
    );

    median_filter b (
        .clk(clk), .rst(rst), .valid_in(v_matrix),
        .p1(p1), .p2(p2), .p3(p3),
        .p4(p4), .p5(p5), .p6(p6),
        .p7(p7), .p8(p8), .p9(p9),
        .median_out(pixel_out),
        .valid_out(valid_out) 
    );

endmodule