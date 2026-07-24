module lab2_RGB_grayscale (
    input        clk,
    input        rst,
    input        valid_in,  
    input  [7:0] bright,     
    output [7:0] out,       
    output       valid_out,  
    output       done      
);

    wire [7:0] r_wire;
    wire [7:0] g_wire;
    wire [7:0] b_wire;

    pixel_stream stream_inst (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .r(r_wire),         
        .g(g_wire),         
        .b(b_wire),         
        .valid_out(valid_out), 
        .done(done)            
    );

    RGB_grayscale calc_inst (
        .r(r_wire),         
        .g(g_wire),        
        .b(b_wire),         
        .bright(bright),     
        .out(out)           
    );

endmodule