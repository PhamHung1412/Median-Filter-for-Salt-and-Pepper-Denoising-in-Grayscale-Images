module matrix33_1 (clk, rst, valid_in, pixel_in, p00, p01, p02, p10, p11, p12, p20, p21, p22, valid_out);
    input clk, rst, valid_in;
    input [7:0] pixel_in;
    output wire [7:0] p00, p01, p02, p10, p11, p12, p20, p21, p22;
    output reg valid_out;

    parameter WIDTH  = 430;
    parameter HEIGHT = 554;

    reg [7:0] c00, c01, c02, c10, c11, c12, c20, c21, c22;
    wire [7:0] data_row1, data_row2;
    reg [9:0] col, row;    
    reg [19:0] pixel_count;

    line_buffer lb2 (.clk(clk), .rst(rst), .valid_in(valid_in), .in(pixel_in),   .out(data_row2));
    line_buffer lb1 (.clk(clk), .rst(rst), .valid_in(valid_in), .in(data_row2),  .out(data_row1)); 
    
    reg [7:0] pixel_in_d1, pixel_in_d2;
    reg [7:0] data_row2_d1;

    always @(posedge clk) begin
        if (!rst) begin
            {c00, c01, c02, c10, c11, c12, c20, c21, c22} <= 0;
            pixel_in_d1 <= 0;
            pixel_in_d2 <= 0;
            data_row2_d1 <= 0;
            valid_out <= 0;
            col <= 0; 
            row <= 0; 
            pixel_count <= 0;
        end else if (valid_in) begin
            pixel_in_d1 <= pixel_in;
            pixel_in_d2 <= pixel_in_d1;
            data_row2_d1 <= data_row2;

            c02 <= c01; c01 <= c00; c00 <= data_row1; 
            c12 <= c11; c11 <= c10; c10 <= data_row2_d1; 
            c22 <= c21; c21 <= c20; c20 <= pixel_in_d2;  

            if (pixel_count < (WIDTH + 3)) begin
                pixel_count <= pixel_count + 1;
                valid_out <= 0;
            end else begin
                valid_out <= 1;
                if (pixel_count == (WIDTH + 3)) begin
                    pixel_count <= pixel_count + 1; 
                end else begin
                    if (col == WIDTH - 1) begin
                        col <= 0;
                        if (row == HEIGHT - 1) row <= 0;
                        else row <= row + 1;
                    end else begin
                        col <= col + 1;
                    end
                end
            end
        end else begin
            valid_out <= 0;
        end
    end

    wire is_left   = (col == 0);
    wire is_right  = (col == WIDTH - 1);
    wire is_top    = (row == 0);
    wire is_bottom = (row == HEIGHT - 1);

    wire [7:0] L0 = is_left ? 8'd0 : c02;
    wire [7:0] L1 = is_left ? 8'd0 : c12;
    wire [7:0] L2 = is_left ? 8'd0 : c22;

    wire [7:0] R0 = is_right ? 8'd0 : c00;
    wire [7:0] R1 = is_right ? 8'd0 : c10;
    wire [7:0] R2 = is_right ? 8'd0 : c20;

    wire [7:0] C0 = c01;
    wire [7:0] C1 = c11;
    wire [7:0] C2 = c21;

    assign p00 = is_top ? 8'd0 : L0;
    assign p01 = is_top ? 8'd0 : C0;
    assign p02 = is_top ? 8'd0 : R0;

    assign p10 = L1;
    assign p11 = C1; 
    assign p12 = R1;

    assign p20 = is_bottom ? 8'd0 : L2;
    assign p21 = is_bottom ? 8'd0 : C2;
    assign p22 = is_bottom ? 8'd0 : R2;

endmodule



