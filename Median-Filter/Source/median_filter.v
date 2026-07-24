module median_filter(clk, rst, valid_in, valid_out, p1, p2, p3, p4, p5, p6, p7, p8, p9, median_out);
    input clk, rst, valid_in;
    input [7:0] p1, p2, p3, p4, p5, p6, p7, p8, p9;
    output reg valid_out;
    output reg [7:0] median_out;

    wire [7:0] max1, med1, min1, max2, med2, min2, max3, med3, min3;
    sort3 row1 (.a(p1), .b(p2), .c(p3), .min(min1), .med(med1), .max(max1));   
    sort3 row2 (.a(p4), .b(p5), .c(p6), .min(min2), .med(med2), .max(max2)); 
    sort3 row3 (.a(p7), .b(p8), .c(p9), .min(min3), .med(med3), .max(max3));

    wire [7:0] maxMin, Med, minMax;
    sort3 max (.a(min1), .b(min2), .c(min3), .min(), .med(), .max(maxMin));   
    sort3 med (.a(med1), .b(med2), .c(med3), .min(), .med(Med), .max()); 
    sort3 min (.a(max1), .b(max2), .c(max3), .min(minMax), .med(), .max());

    wire [7:0] median;
    sort3 median_final (.a(minMax), .b(Med), .c(maxMin), .min(), .med(median), .max()); 

    always @(posedge clk) begin
        if(!rst) begin
            valid_out <= 0;
            median_out <= 0;
        end
        else begin
            valid_out <= valid_in; 
            if(valid_in) begin      
                median_out <= median;
            end
        end
    end
endmodule

