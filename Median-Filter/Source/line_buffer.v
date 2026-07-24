module line_buffer (clk, rst, in, out, valid_in);
  parameter WIDTH = 430;
  input clk, rst, valid_in;
  input wire [7:0] in; 
  output reg [7:0] out;
  
  reg [7:0] ram [0:WIDTH-1];
  reg [8:0] ptr, cnt;
  
  always @(posedge clk) begin
    if(!rst) begin
      ptr <= 0;
		  out <= 0;
    end
    else if(valid_in) begin 
      out <= ram[ptr];
      ram[ptr] <= in;
      if(ptr == WIDTH - 1)
        ptr <= 0;
      else
        ptr <= ptr + 1;
    end
  end
endmodule
    
