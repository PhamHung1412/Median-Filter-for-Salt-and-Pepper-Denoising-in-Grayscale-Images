module sort3 (a, b, c, min, med, max);
  input [7:0] a, b, c;
  output wire [7:0] min, med, max;
  
  wire [7:0] min12, max12, temp;

  assign min12 = (a < b) ? a : b;
  assign max12 = (a > b) ? a : b;
      
  assign min = (min12 < c) ? min12 : c;
  assign max = (max12 > c) ? max12 : c;
      
  assign temp = (max12 > c) ? c : max12;
  assign med = (min12 > temp) ? min12 : temp;
endmodule
