`timescale 1ns/1ps

module tb_lab2_RGB_grayscale;
    parameter IMG_W = 2048;
    parameter IMG_H = 1365;
    parameter TOTAL_PIXEL = IMG_W * IMG_H;

    reg        clk;
    reg        rst;
    reg        valid_in;
    reg  [7:0] bright;
    wire [7:0] gray_out;
    wire       gray_valid;
    wire       is_done;

    integer f_out;

    lab2_RGB_grayscale uut (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .bright(bright),
        .out(gray_out),
        .valid_out(gray_valid),
        .done(is_done)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 0;
        valid_in = 0;
        bright = 8'd10;

        f_out = $fopen("gray_output.txt", "w");

        $readmemh("rgb_input.txt", uut.stream_inst.ram);

        #20 rst = 1;       

        #20 valid_in = 1; 

        wait (is_done == 1'b1);

        valid_in = 0;        
        #100;                 
        $display("Hoan thanh");
        $fclose(f_out);
        $finish;
    end

    always @(posedge clk) begin
        if (gray_valid) begin
            $fwrite(f_out, "%02x\n", gray_out);
        end
    end

endmodule