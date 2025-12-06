module stage4_idct(
    parameter IW  = 25
)(
    input logic i_clk,
    input logic i_rst_n,
    input logic i_enable,

    input logic signed [IW - 1:0] r_s3_idct_x0,
    input logic signed [IW - 1:0] r_s3_idct_x1,
    input logic signed [IW:0] r_s3_idct_x2,
    input logic signed [IW:0] r_s3_idct_x3,
    input logic signed [IW:0] r_s3_idct_x4,
    input logic signed [IW:0] r_s3_idct_x5,
    input logic signed [IW:0] r_s3_idct_x6,
    input logic signed [IW:0] r_s3_idct_x7,

    input logic signed [IW -2:0] r_s2_s3_idct_x1;
    input logic signed [IW -2:0] r_s2_s3_idct_x3;
    input logic signed [IW -2:0] r_s2_s3_idct_x5;
    input logic signed [IW -2:0] r_s2_s3_idct_x7;


    output logic signed [IW:0] r_s4_idct_x0,
    output logic signed [IW:0] r_s4_idct_x1,
    output logic signed [IW + 1:0] r_s4_idct_x2,
    output logic signed [IW + 1:0] r_s4_idct_x3,
    output logic signed [IW + 1:0] r_s4_idct_x4,
    output logic signed [IW + 1:0] r_s4_idct_x5,
    output logic signed [IW + 1:0] r_s4_idct_x6,
    output logic signed [IW + 1:0] r_s4_idct_x7,
);

    logic signed [IW + 1:0] s4_idct_x0;
	logic signed [IW + 1:0] s4_idct_x1;
	logic signed [IW + 1:0] s4_idct_x2;
	logic signed [IW + 1:0] s4_idct_x3;
	logic signed [IW + 1:0] s4_idct_x4;
	logic signed [IW + 1:0] s4_idct_x5;
	logic signed [IW + 1:0] s4_idct_x6;
	logic signed [IW + 1:0] s4_idct_x7;


    logic signed [IW + 1:0] w_s4_idct_x0;
	logic signed [IW + 1:0] w_s4_idct_x1;
	logic signed [IW + 1:0] w_s4_idct_x2;
	logic signed [IW + 1:0] w_s4_idct_x3;
	logic signed [IW + 1:0] w_s4_idct_x4;
	logic signed [IW + 1:0] w_s4_idct_x5;
	logic signed [IW + 1:0] w_s4_idct_x6;
	logic signed [IW + 1:0] w_s4_idct_x7;

    butterfly_unit #(
        .WIDTH(IW)
    )bf_8i_o9_1(
        .operand_1(r_s3_idct_x0),
        .operand_2(r_s3_idct_x4),
        .sum       (s4_idct_x0),
        .diff      (s4_idct_x4)
    );

    butterfly_unit #(
        .WIDTH(IW)
    )bf_8i_o9_2(
        .operand_1(r_s3_idct_x1),
        .operand_2(r_s3_idct_x5),
        .sum       (s4_idct_x1),
        .diff      (s4_idct_x5)
    );

    always_comb begin
        s4_idct_x2 = 
        s4_idct_x3 = 
        s4_idct_x6 = 
        s4_idct_x7 =  
    end
    
    
    


`
endmodule