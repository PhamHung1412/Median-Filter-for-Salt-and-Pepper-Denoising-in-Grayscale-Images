module pixel_stream (clk, rst, valid_in, r, g, b, valid_out, done);
  parameter PIXEL = 2795520;
  input clk, rst, valid_in; 
  output reg [7:0] r, b, g;
  output reg valid_out;
  output done;
  
  reg [23:0] ram [0:PIXEL-1];
  reg [31:0] cnt; 
  
  always @(posedge clk) begin
    if(!rst) begin
      cnt <= 0;
      r <= 0;
      g <= 0;
      b <= 0;
      valid_out <= 0;
    end
    else if( valid_in && (cnt < PIXEL)) begin 
        r <= ram[cnt][23:16];
        g <= ram[cnt][15:8];
        b <= ram[cnt][7:0];
        valid_out <= 1;
        cnt <= cnt + 1;
    end 
    else valid_out <= 0; 
  end
  assign done = (cnt == PIXEL);
endmodule
    
