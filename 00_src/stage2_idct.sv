module stage2_idct #(    
    parameter IW = 17
)(
    // System clock - Asynchornous reset active low
    input logic i_clk,
    input logic i_rst_n,

    // 8 - point input 
    input logic signed [IW + 5:0]  r_s1_idct_x0_1,
    input logic signed [IW + 5:0]  r_s1_idct_x0_2,
    input logic signed [IW + 5:0]  r_s1_idct_x1  ,
    input logic signed [IW + 5:0]  r_s1_idct_x2  ,
    input logic signed [IW + 5:0]  r_s1_idct_x3  ,
    input logic signed [IW + 5:0]  r_s1_idct_x4_1,
    input logic signed [IW + 5:0]  r_s1_idct_x4_2,
    input logic signed [IW + 5:0]  r_s1_idct_x5  ,
    input logic signed [IW + 5:0]  r_s1_idct_x6  ,
    input logic signed [IW + 5:0]  r_s1_idct_x7  ,
    input logic signed [IW - 2:0]  r_i_s1_idct_x2, 
    input logic signed [IW - 2:0]  r_i_s1_idct_x6, 

    // enable signal
    input logic          i_enable,

    // 8-point DCT result
    output logic signed [IW + 6:0]  r_s2_dct_x0  ,
    output logic signed [IW + 6:0]  r_s2_dct_x1  ,
    output logic signed [IW + 6:0]  r_s2_dct_x2  ,
    output logic signed [IW + 6:0]  r_s2_dct_x3  ,
    output logic signed [IW + 6:0]  r_s2_dct_x4  ,
    output logic signed [IW + 6:0]  r_s2_dct_x5  ,
    output logic signed [IW + 6:0]  r_s2_dct_x6  ,
    output logic signed [IW + 6:0]  r_s2_dct_x7  ,
    // busy signal
    output logic          o_busy
);

    logic signed [IW + 6:0] s2_idct_x0;
	logic signed [IW + 6:0] s2_idct_x1;
	logic signed [IW + 6:0] s2_idct_x2;
	logic signed [IW + 6:0] s2_idct_x3;
	logic signed [IW + 6:0] s2_idct_x4;
	logic signed [IW + 6:0] s2_idct_x5;
	logic signed [IW + 6:0] s2_idct_x6;
	logic signed [IW + 6:0] s2_idct_x7;	

    logic signed [IW + 6:0] w_s2_idct_x0;
	logic signed [IW + 6:0] w_s2_idct_x1;
	logic signed [IW + 6:0] w_s2_idct_x2;
	logic signed [IW + 6:0] w_s2_idct_x3;
	logic signed [IW + 6:0] w_s2_idct_x4;
	logic signed [IW + 6:0] w_s2_idct_x5;
	logic signed [IW + 6:0] w_s2_idct_x6;
	logic signed [IW + 6:0] w_s2_idct_x7;	

 always_comb begin
    s2_idct_x0 = r_s1_idct_x0_1 - r_s1_idct_x0_2;
    s2_idct_x1 = r_s1_idct_x1;
    s2_idct_x2 = r_s1_idct_x2   + r_i_s1_idct_x2;
    s2_idct_x3 = r_s1_idct_x3;

    s2_idct_x4 = r_s1_idct_x4_1 - r_s1_idct_x4_2;
    s2_idct_x5 = r_s1_idct_x5;
    s2_idct_x6 = r_s1_idct_x6   + r_i_s1_idct_x6;
    s2_idct_x7 = r_s1_idct_x7;
 end

   always @(posedge i_clk) begin
        if (~i_rst_n) begin
            w_s2_idct_x0 <= 9'b0;
            w_s2_idct_x1 <= 9'b0;
            w_s2_idct_x2 <= 9'b0;
            w_s2_idct_x3 <= 9'b0;
            w_s2_idct_x4 <= 9'b0;
            w_s2_idct_x5 <= 9'b0;
            w_s2_idct_x6 <= 9'b0;
            w_s2_idct_x7 <= 9'b0;
        end
		else if (i_enable) begin
		    w_s2_idct_x0 <= s2_idct_x0;
            w_s2_idct_x1 <= s2_idct_x1;
            w_s2_idct_x2 <= s2_idct_x2;
            w_s2_idct_x3 <= s2_idct_x3; 
            w_s2_idct_x4 <= s2_idct_x4;
            w_s2_idct_x5 <= s2_idct_x5;
            w_s2_idct_x6 <= s2_idct_x6;
            w_s2_idct_x7 <= s2_idct_x7;
        end
  end

  always_comb begin
    r_s2_idct_x0 = w_s2_idct_x0;  
    r_s2_idct_x1 = w_s2_idct_x1;  
    r_s2_idct_x2 = w_s2_idct_x2;  
    r_s2_idct_x3 = w_s2_idct_x3;  
    r_s2_idct_x4 = w_s2_idct_x4;
    r_s2_idct_x5 = w_s2_idct_x5;  
    r_s2_idct_x6 = w_s2_idct_x6;  
    r_s2_idct_x7 = w_s2_idct_x7;
  end 
  
endmodule