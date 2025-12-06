module stage4_dct #(    
    parameter IW = 12
)(
    // System clock - Asynchornous reset active low
    input logic i_clk,
    input logic i_rst_n,

    // 8 - point input 
    input logic signed [IW-1:0] r_s3_dct_x0,
    input logic signed [IW-1:0] r_s3_dct_x1,
    input logic signed [IW-1:0] r_s3_dct_x2,
    input logic signed [IW-1:0] r_s3_dct_x3,
    input logic signed [IW-1:0] r_s3_dct_x4,
    input logic signed [IW-1:0] r_s3_dct_x5,
    input logic signed [IW-1:0] r_s3_dct_x6,
    input logic signed [IW-1:0] r_s3_dct_x7,

    
    // enable signal
    input logic          i_enable,

    // 8-point DCT result
    output logic signed [IW + 6:0]  r_s4_dct_x0_1,
    output logic signed [IW + 6:0]  r_s4_dct_x0_2,
    output logic signed [IW + 6:0]  r_s4_dct_x1  ,
    output logic signed [IW + 6:0]  r_s4_dct_x2  ,
    output logic signed [IW + 6:0]  r_s4_dct_x3  ,
    output logic signed [IW + 6:0]  r_s4_dct_x4_1,
    output logic signed [IW + 6:0]  r_s4_dct_x4_2,
    output logic signed [IW + 6:0]  r_s4_dct_x5  ,
    output logic signed [IW + 6:0]  r_s4_dct_x6  ,
    output logic signed [IW + 6:0]  r_s4_dct_x7  ,
    output logic signed [IW-1:0] r_s4_s3_dct_x2,
    output logic signed [IW-1:0] r_s4_s3_dct_x6,
    // busy signal
    output logic          o_busy
);

    logic signed [IW + 6:0] s4_dct_x0_2;
    logic signed [IW + 6:0] s4_dct_x0_1; 
	logic signed [IW + 6:0] s4_dct_x1;
	logic signed [IW + 6:0] s4_dct_x2;
	logic signed [IW + 6:0] s4_dct_x3;
	logic signed [IW + 6:0] s4_dct_x4_1;
    logic signed [IW + 6:0] s4_dct_x4_2;
	logic signed [IW + 6:0] s4_dct_x5;
	logic signed [IW + 6:0] s4_dct_x6;
	logic signed [IW + 6:0] s4_dct_x7;	

    logic signed [IW + 6:0] w_s4_dct_x0_2;
    logic signed [IW + 6:0] w_s4_dct_x0_1; 
	logic signed [IW + 6:0] w_s4_dct_x1;
	logic signed [IW + 6:0] w_s4_dct_x2;
	logic signed [IW + 6:0] w_s4_dct_x3;
	logic signed [IW + 6:0] w_s4_dct_x4_1;
    logic signed [IW + 6:0] w_s4_dct_x4_2;
	logic signed [IW + 6:0] w_s4_dct_x5;
	logic signed [IW + 6:0] w_s4_dct_x6;
	logic signed [IW + 6:0] w_s4_dct_x7;
    
    logic signed [IW - 1:0] w_s4_s3_dct_x2;
    logic signed [IW - 1:0] w_s4_s3_dct_x6;

 always_comb begin
    s4_dct_x0_1 = (r_s3_dct_x0 <<< 5) + (r_s3_dct_x0 <<< 6);
    s4_dct_x0_2 = (r_s3_dct_x0)       + (r_s3_dct_x0 <<< 2);
    s4_dct_x1   = (r_s3_dct_x1 <<< 6) - (r_s3_dct_x1 <<< 2);
    s4_dct_x2   = (r_s3_dct_x2 <<< 6) - (r_s3_dct_x2 <<< 3);
    s4_dct_x3   = (r_s3_dct_x3 <<< 6) - (r_s3_dct_x3 <<< 2);

    s4_dct_x4_1 = (r_s3_dct_x4 <<< 5) + (r_s3_dct_x4 <<< 6);
    s4_dct_x4_2 = (r_s3_dct_x4)       + (r_s3_dct_x4 <<< 2);
    s4_dct_x5   = (r_s3_dct_x5 <<< 6) - (r_s3_dct_x5 <<< 2);
    s4_dct_x6   = (r_s3_dct_x6 <<< 6) - (r_s3_dct_x6 <<< 3);
    s4_dct_x7   = (r_s3_dct_x7 <<< 6) - (r_s3_dct_x7 <<< 2);
 end

   always @(posedge i_clk) begin
        if (~i_rst_n) begin
            w_s4_dct_x0_1 <= 9'b0;
            w_s4_dct_x0_2 <= 9'b0;
            w_s4_dct_x1   <= 9'b0;
            w_s4_dct_x2   <= 9'b0;
            w_s4_dct_x3   <= 9'b0;
            w_s4_dct_x4_1 <= 9'b0;
            w_s4_dct_x0_2 <= 9'b0;
            w_s4_dct_x5   <= 9'b0;
            w_s4_dct_x6   <= 9'b0;
            w_s4_dct_x7   <= 9'b0;            
        end
		else if (i_enable) begin
		    w_s4_dct_x0_2 <= s4_dct_x0_2;
            w_s4_dct_x0_1 <= s4_dct_x0_1;
		    w_s4_dct_x1   <= s4_dct_x1;
		    w_s4_dct_x2   <= s4_dct_x2;
		    w_s4_dct_x3   <= s4_dct_x3;
		    w_s4_dct_x4_2 <= s4_dct_x4_2;
            w_s4_dct_x4_1 <= s4_dct_x4_1; 
		    w_s4_dct_x5   <= s4_dct_x5;
		    w_s4_dct_x6   <= s4_dct_x6;
		    w_s4_dct_x7   <= s4_dct_x7;
          w_s4_s3_dct_x2<= r_s3_dct_x2;
          w_s4_s3_dct_x6<= r_s3_dct_x6;
        end
  end

  always_comb begin
    r_s4_dct_x0_1  = w_s4_dct_x0_1; 
    r_s4_dct_x0_2  = w_s4_dct_x0_2;  
    r_s4_dct_x1    = w_s4_dct_x1;  
    r_s4_dct_x2    = w_s4_dct_x2;  
    r_s4_dct_x3    = w_s4_dct_x3;  
    r_s4_dct_x4_1  = w_s4_dct_x4_1;
    r_s4_dct_x4_2  = w_s4_dct_x4_2;
    r_s4_dct_x5    = w_s4_dct_x5;  
    r_s4_dct_x6    = w_s4_dct_x6;  
    r_s4_dct_x7    = w_s4_dct_x7;
    r_s4_s3_dct_x2 = w_s4_s3_dct_x2;
    r_s4_s3_dct_x6 = w_s4_s3_dct_x6;
  end 
  
endmodule