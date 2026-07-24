`timescale 1ns / 1ps

module tb_sort3;
  reg [7:0] a;
  reg [7:0] b;
  reg [7:0] c;
  
  wire [7:0] min;
  wire [7:0] med;
  wire [7:0] max;

  sort3 dut (
    .a(a),
    .b(b),
    .c(c),
    .min(min),
    .med(med),
    .max(max)
  );

  initial begin
    $display("Th?i gian |  a   b   c  | min med max");
    $display("---------------------------------------");

    $monitor("%4t ns  | %3d %3d %3d | %3d %3d %3d", $time, a, b, c, min, med, max);

    a = 8'd10; b = 8'd20; c = 8'd30; 
    #10; 

    a = 8'd100; b = 8'd50; c = 8'd10; 
    #10;

    a = 8'd45; b = 8'd120; c = 8'd15; 
    #10;

    a = 8'd75; b = 8'd25; c = 8'd75; 
    #10;

    a = 8'd99; b = 8'd99; c = 8'd99; 
    #10;

    a = 8'd255; b = 8'd0; c = 8'd128; 
    #10;

    $display("---------------------------------------");
    $display("Mô ph?ng hoàn t?t!");
    $finish;
  end

endmodule
