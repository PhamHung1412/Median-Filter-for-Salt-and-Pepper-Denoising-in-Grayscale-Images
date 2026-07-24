`timescale 1ns / 1ps

module tb_lab2_median_filter;

    parameter WIDTH = 430;
    parameter HEIGHT = 554;

    reg clk;
    reg rst;
    reg valid_in;
    reg [7:0] pixel_in;
    
    wire valid_out;
    wire [7:0] pixel_out;

    integer file_in;
    integer file_out;
    integer i;
    integer scan_result;

    lab2_median_filter #(
        .WIDTH(WIDTH),
        .HEIGHT(HEIGHT)
    ) dut (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .pixel_in(pixel_in),
        .valid_out(valid_out),
        .pixel_out(pixel_out)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    always @(posedge clk) begin
        if (valid_out) begin
            $fwrite(file_out, "%0d\n", pixel_out);
        end
    end

    initial begin
        file_in = $fopen("pic_input.txt", "r");
        file_out = $fopen("pic_out.txt", "w");

        if (file_in == 0) begin
            $display("Loi: Khong the mo file pic_input.txt");
            $finish;
        end

        rst = 0;
        valid_in = 0;
        pixel_in = 0;

        #20;
        rst = 1;
        #15;

        while (!$feof(file_in)) begin
            @(posedge clk);
            scan_result = $fscanf(file_in, "%d\n", pixel_in);
            if (scan_result == 1) begin
                valid_in <= 1;
            end
        end

        for (i = 0; i < WIDTH + 10; i = i + 1) begin
            @(posedge clk);
            valid_in <= 1;
            pixel_in <= 8'h00;
        end

        @(posedge clk);
        valid_in <= 0;

        #150;

        $fclose(file_in);
        $fclose(file_out);
        $display("Da hoan thanh loc anh va ghi ra file pic_out.txt");
        $finish;
    end

endmodule