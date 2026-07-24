`timescale 1ns / 1ps

module tb_matrix33_1;

    // Thu nh? kích th??c ?nh ?? d? dàng xem waveform trên ModelSim/Vivado
    parameter TEST_WIDTH = 5;
    parameter TEST_HEIGHT = 5;

    // Khai báo tín hi?u
    reg clk;
    reg rst;
    reg valid_in;
    reg [7:0] pixel_in;

    wire [7:0] p00, p01, p02, p10, p11, p12, p20, p21, p22;
    wire valid_out;

    // Kh?i t?o Module c?n test (DUT)
    matrix33_1 #(
        .WIDTH(TEST_WIDTH),
        .HEIGHT(TEST_HEIGHT)
    ) dut (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .pixel_in(pixel_in),
        .p00(p00), .p01(p01), .p02(p02),
        .p10(p10), .p11(p11), .p12(p12),
        .p20(p20), .p21(p21), .p22(p22),
        .valid_out(valid_out)
    );

    // T?o xung clock (chu k? 10ns -> 100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Kh?i t?o d? li?u test
    integer row, col, flush;

    initial begin
        // 1. Kh?i t?o giá tr? ban ??u
        rst = 0;
        valid_in = 0;
        pixel_in = 0;

        // 2. Reset h? th?ng
        #20;
        rst = 1; // Nh? reset
        #15;     // ??i m?t chút cho h? th?ng ?n ??nh tr??c c?nh lên ti?p theo

        $display("--- BAT DAU GUI DU LIEU ANH %0dx%0d ---", TEST_WIDTH, TEST_HEIGHT);

        // 3. B?t ??u ??y d? li?u ?nh vào
        // D? li?u ???c t?o có quy lu?t ?? d? nhìn: Hàng 0 là 1,2,3,4,5. Hàng 1 là 11,12,13,14,15...
        for (row = 0; row < TEST_HEIGHT; row = row + 1) begin
            for (col = 0; col < TEST_WIDTH; col = col + 1) begin
                @(posedge clk);
                valid_in = 1;
                pixel_in = (row * 10) + col + 1; 
            end
        end

        $display("--- DA GUI XONG ANH, BAT DAU FLUSH ---");

        // 4. Quá trình Flush (X? data)
        // C?n c?p thêm ít nh?t (WIDTH + 2) xung clock có valid_in = 1 ?? ??y các hàng cu?i cùng ra kh?i Line Buffer
        for (flush = 0; flush < TEST_WIDTH + 3; flush = flush + 1) begin
            @(posedge clk);
            valid_in = 1;
            pixel_in = 8'hFF; // G?i d? li?u rác (FF) vào, m?ch s? t? ng?t không dùng ??n rác này nh? bi?n ??m row/col n?i b?
        end

        // 5. K?t thúc truy?n
        @(posedge clk);
        valid_in = 0;
        pixel_in = 0;

        // ??i thêm m?t chút ?? quan sát waveform r?i d?ng
        #150;
        $display("--- KET THUC MO PHONG ---");
        $finish;
    end

    // (Tùy ch?n) In k?t qu? ra console khi valid_out = 1
    always @(posedge clk) begin
        if (valid_out) begin
            $display("Time: %0t | Out Matrix:", $time);
            $display("[%3d, %3d, %3d]", p00, p01, p02);
            $display("[%3d, %3d, %3d]", p10, p11, p12);
            $display("[%3d, %3d, %3d]", p20, p21, p22);
            $display("-------------------");
        end
    end

endmodule