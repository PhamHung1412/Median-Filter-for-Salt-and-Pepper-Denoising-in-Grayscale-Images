module matrix33 (
  input clk, rst, valid_in,
  input [7:0] pixel_in,
  output reg [7:0] p1, p2, p3, p4, p5, p6, p7, p8, p9,
  output reg valid_out,
  output reg is_border
);

  parameter WIDTH = 430;
  parameter HEIGHT = 554;

  wire [7:0] data_row1, data_row2;
  reg [15:0] cnt;
  reg [10:0] col_cnt;
  reg [10:0] row_cnt;

  line_buffer row1 (
    .clk(clk),
    .rst(rst),
    .valid_in(valid_in),
    .in(data_row2),
    .out(data_row1)
  );

  line_buffer row2 (
    .clk(clk),
    .rst(rst),
    .valid_in(valid_in),
    .in(pixel_in),
    .out(data_row2)
  );

  always @(posedge clk) begin
    if(!rst) begin
      p1 <= 0; p2 <= 0; p3 <= 0;
      p4 <= 0; p5 <= 0; p6 <= 0;
      p7 <= 0; p8 <= 0; p9 <= 0;
      valid_out <= 0;
      cnt <= 0;
      col_cnt <= 0;
      row_cnt <= 0;
      is_border <= 0;
    end
    else if(valid_in) begin
      p1 <= p2; p2 <= p3; p3 <= data_row1;
      p4 <= p5; p5 <= p6; p6 <= data_row2;
      p7 <= p8; p8 <= p9; p9 <= pixel_in;

      if(cnt < ((2 * WIDTH) + 4)) begin
        cnt <= cnt + 1;
        valid_out <= 0;
        is_border <= 0;
      end else begin
        valid_out <= 1;
        
        if (col_cnt == WIDTH - 1) begin
          col_cnt <= 0;
          if (row_cnt == HEIGHT - 1) row_cnt <= 0;
          else row_cnt <= row_cnt + 1;
        end else begin
          col_cnt <= col_cnt + 1;
        end

        if (col_cnt == 1 || col_cnt == 0 || row_cnt == 1 || row_cnt == 0) begin
          is_border <= 1'b1;
        end else begin
          is_border <= 1'b0;
        
        end
      end
    end
  end
    
endmodule