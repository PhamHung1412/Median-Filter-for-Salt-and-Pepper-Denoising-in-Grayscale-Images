`timescale 1ns/1ps

module tb_line_bufer;

    // Parameters cho ma tr?n nh?
    parameter DATA_WIDTH = 8;
    parameter IMG_WIDTH  = 4;
    parameter IMG_HEIGHT = 4;
    parameter CLK_PERIOD = 10;

    reg                     clk;
    reg                     rst_n;
    reg  [DATA_WIDTH-1:0]   pixel_in;
    reg                     valid_in;
    wire                    ready_in;
    
    wire [DATA_WIDTH-1:0]   pixel_out;
    wire                    valid_out;

    // ??nh ngh?a ma tr?n 4x4 nh? ví d? c?a b?n
    reg [7:0] test_matrix [0:3][0:3];
    
    // Clock generation
    initial clk = 0;
    always #(CLK_PERIOD/2) clk = ~clk;

    // DUT Instantiation
    line_buffer #(
        .IMG_WIDTH(IMG_WIDTH),
        .IMG_HEIGHT(IMG_HEIGHT),
        .DATA_WIDTH(DATA_WIDTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .ready_in(ready_in),
        .pixel_out(pixel_out),
        .valid_out(valid_out)
    );

    integer r, c;

    initial begin
        // Kh?i t?o ma tr?n d? li?u m?u
        test_matrix[0][0]=1; test_matrix[0][1]=2; test_matrix[0][2]=3; test_matrix[0][3]=4;
        test_matrix[1][0]=2; test_matrix[1][1]=3; test_matrix[1][2]=4; test_matrix[1][3]=5;
        test_matrix[2][0]=3; test_matrix[2][1]=4; test_matrix[2][2]=5; test_matrix[2][3]=6;
        test_matrix[3][0]=4; test_matrix[3][1]=5; test_matrix[3][2]=6; test_matrix[3][3]=7;

        // Reset h? th?ng
        rst_n = 0;
        pixel_in = 0;
        valid_in = 0;
        #(CLK_PERIOD * 2);
        rst_n = 1;
        @(posedge clk);

        // C?p d? li?u 4x4 vào module
        for (r = 0; r < IMG_HEIGHT; r = r + 1) begin
            for (c = 0; c < IMG_WIDTH; c = c + 1) begin
                // ??i cho ??n khi module s?n sàng nh?n pixel m?i
                while (!ready_in) begin
                    valid_in = 0; // T?m d?ng c?p n?u module ?ang b?n padding
                    @(posedge clk);
                end
                
                // C?p pixel t? ma tr?n
                pixel_in = test_matrix[r][c];
                valid_in = 1;
                @(posedge clk);
            end
        end

        // K?t thúc d? li?u ??u vào
        valid_in = 0;
        pixel_in = 0;

        // Ch? module xu?t n?t các pixel padding còn l?i (hàng cu?i cùng)
        #(CLK_PERIOD * 50);
        $display("Sim k?t thúc!");
        $finish;
    end

    // Monitor: In k?t qu? d??i d?ng ma tr?n 6x6 ?? d? quan sát
    integer out_c = 0;
    integer out_r = 0;
    
    initial $display("\n--- KET QUA MA TRAN 6x6 SAU PADDING ---");
    
    always @(posedge clk) begin
        if (valid_out) begin
            $write("%3d ", pixel_out); // In pixel trên cùng 1 hàng
            
            if (out_c == 5) begin // PADDED_W - 1 = 6-1 = 5
                $write("\n"); // Xu?ng dòng khi h?t hàng
                out_c <= 0;
                out_r <= out_r + 1;
            end else begin
                out_c <= out_c + 1;
            end
        end
    end

endmodule