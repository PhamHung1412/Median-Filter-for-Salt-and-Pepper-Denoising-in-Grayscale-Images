`timescale 1ns / 1ps

module tb_matrix33;

  reg clk;
  reg rst;
  reg valid_in;
  reg [7:0] pixel_in;

  wire [7:0] p1, p2, p3, p4, p5, p6, p7, p8, p9;
  wire valid_out;

  matrix33 dut (
    .clk(clk),
    .rst(rst),
    .valid_in(valid_in),
    .pixel_in(pixel_in),
    .p1(p1), .p2(p2), .p3(p3),
    .p4(p4), .p5(p5), .p6(p6),
    .p7(p7), .p8(p8), .p9(p9),
    .valid_out(valid_out)
  );

  defparam dut.row1.WIDTH = 4;
  defparam dut.row2.WIDTH = 4;

  always #5 clk = ~clk;

  integer i;

  initial begin
    clk = 0;
    rst = 0;
    valid_in = 0;
    pixel_in = 0;

    $display("==================================================");
    $display("BAT DAU MO PHONG MATRIX33 (Voi anh gia lap 5x5)");
    $display("==================================================");

    #15; 
    rst = 1; 
    
    for (i = 1; i <= 25; i = i + 1) begin
      @(posedge clk);
      valid_in <= 1;
      pixel_in <= i;
    end

    @(posedge clk);
    valid_in <= 0;
    pixel_in <= 0;

    #50;
    $display("Hoan tat mo phong!");
    $finish;
  end

  integer valid_count = 0;
  always @(negedge clk) begin
    if (valid_in) begin
      valid_count = valid_count + 1;

      if (valid_count >= 14) begin
        $display("Thoi gian: %0t ns | Ma tran tai pixel thu %0d:", $time, valid_count);
        $display("  [%3d] [%3d] [%3d]", p1, p2, p3);
        $display("  [%3d] [%3d] [%3d]", p4, p5, p6);
        $display("  [%3d] [%3d] [%3d]", p7, p8, p9);
        $display("--------------------------------");
      end
    end
  end

endmodule
