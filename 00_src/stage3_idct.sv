module stage3_idct #(    
    parameter IW = 24
)(
    // System clock - Asynchornous reset active low
    input logic i_clk,
    input logic i_rst_n,

    // 8 - point input 
    input logic signed [IW-1:0] r_s2_idct_x0,
    input logic signed [IW-1:0] r_s2_idct_x1,
    input logic signed [IW-1:0] r_s2_idct_x2,
    input logic signed [IW-1:0] r_s2_idct_x3,
    input logic signed [IW-1:0] r_s2_idct_x4,
    input logic signed [IW-1:0] r_s2_idct_x5,
    input logic signed [IW-1:0] r_s2_idct_x6,
    input logic signed [IW-1:0] r_s2_idct_x7,
    
    // enable signal
    input logic          i_enable,

    // 8-point DCT result
    output logic signed [IW:0] r_s3_idct_x0,
    output logic signed [IW:0] r_s3_idct_x1,
    output logic signed [IW + 1:0] r_s3_idct_x2,
    output logic signed [IW + 1:0] r_s3_idct_x3,
    output logic signed [IW + 1:0] r_s3_idct_x4,
    output logic signed [IW + 1:0] r_s3_idct_x5,
    output logic signed [IW + 1:0] r_s3_idct_x6,
    output logic signed [IW + 1:0] r_s3_idct_x7,

    output logic signed [IW - 1:0] r_s2_s3_idct_x1;
    output logic signed [IW - 1:0] r_s2_s3_idct_x3;
    output logic signed [IW - 1:0] r_s2_s3_idct_x5;
    output logic signed [IW - 1:0] r_s2_s3_idct_x7;

	 

    // busy signal
     output logic          o_busy
);

	logic signed [IW:0] s3_idct_x0;
	logic signed [IW:0] s3_idct_x1;
	logic signed [IW:0] s3_idct_x2;
	logic signed [IW:0] s3_idct_x3;
	logic signed [IW+1:0] s3_idct_x4;
	logic signed [IW+1:0] s3_idct_x5;
	logic signed [IW:0] s3_idct_x6;
	logic signed [IW:0] s3_idct_x7;	
	
	logic signed [IW:0] w_s3_idct_x0;
	logic signed [IW:0] w_s3_idct_x1;
	logic signed [IW:0] w_s3_idct_x2;
	logic signed [IW:0] w_s3_idct_x3;
	logic signed [IW+1:0] w_s3_idct_x4;
	logic signed [IW+1:0] w_s3_idct_x5;
	logic signed [IW:0] w_s3_idct_x6;
	logic signed [IW:0] w_s3_idct_x7;
	
	butterfly_unit #(
        .WIDTH(IW)
    )bf_8i_o9_1(
        .operand_1(r_s2_idct_x0),
        .operand_2(r_s2_idct_x4),
        .sum       (s3_idct_x0),
        .diff      (s3_idct_x1)
    );

    butterfly_unit #(
        .WIDTH(IW)
    )bf_8i_o9_2(
        .operand_1(r_s2_idct_x1),
        .operand_2(r_s2_idct_x5),
        .sum       (s3_idct_x2),
        .diff      (s3_idct_x3)
    );

    butterfly_unit #(
        .WIDTH(IW + 1) 
    )bf_8i_o9_3(
        .operand_1(r_s2_idct_x2 <<< 1),
        .operand_2(r_s2_idct_x6 <<< 1),
        .sum       (s3_idct_x4),
        .diff      (s3_idct_x5)
    );

    butterfly_unit #(
        .WIDTH(IW) 
    )bf_8i_o9_4(
        .operand_1(r_s2_dct_x3),
        .operand_2(r_s2_dct_x7),
        .sum       (s3_dct_x6),
        .diff      (s3_dct_x7)
    );
	 
	always @(posedge i_clk) begin
        if (~i_rst_n) begin
            w_s3_idct_x0 <= 9'b0;
            w_s3_idct_x1 <= 9'b0;
            w_s3_idct_x2 <= 9'b0;
            w_s3_idct_x3 <= 9'b0;
            w_s3_idct_x4 <= 9'b0;
            w_s3_idct_x5 <= 9'b0;
            w_s3_idct_x6 <= 9'b0;
            w_s3_idct_x7 <= 9'b0;
        end
		else if (i_enable) begin
		    w_s3_idct_x0 <= s3_idct_x0;
		    w_s3_idct_x1 <= s3_idct_x1;
		    w_s3_idct_x2 <= s3_idct_x2;
		    w_s3_idct_x3 <= s3_idct_x3;
		    w_s3_idct_x4 <= s3_idct_x4;
		    w_s3_idct_x5 <= s3_idct_x5;
		    w_s3_idct_x6 <= s3_idct_x6;
		    w_s3_idct_x7 <= s3_idct_x7;
        end
	end

    always_comb begin
        r_s3_idct_x0    = w_s3_idct_x0;
        r_s3_idct_x1    = w_s3_idct_x1;
	    r_s3_idct_x2    = w_s3_idct_x2 <<< 1;
        r_s3_idct_x3    = w_s3_idct_x3 <<< 1;
        r_s3_idct_x4    = w_s3_idct_x4;
        r_s3_idct_x5    = w_s3_idct_x5;
        r_s3_idct_x6    = w_s3_idct_x6 <<< 1;
        r_s3_idct_x7    = w_s3_idct_x7 <<< 1;
        
        r_s2_s3_idct_x1 = r_s2_idct_x1;
        r_s2_s3_idct_x3 = r_s2_idct_x3;
        r_s2_s3_idct_x5 = r_s2_idct_x5;
        r_s2_s3_idct_x7 = r_s2_idct_x7;
    end
endmodule