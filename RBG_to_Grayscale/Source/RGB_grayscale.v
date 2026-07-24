module RGB_grayscale(r, g, b, bright, out);
	input [7:0] r, g, b, bright;
	output reg [7:0] out;
	
	reg [16:0] temp;
	
	always @(*) begin
		temp = (r * 77) + (g * 150) + (b * 29);
		temp = (temp >> 8) + bright;
		if(temp > 255)
			out = 255;
		else 
		  out = temp[7:0];
	end
endmodule
