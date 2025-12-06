module stage1_dct #(    
    parameter IW = 8
)(
    // System clock - Asynchornous reset active low
    input logic i_clk,
    input logic i_rst_n,

    // 8 - point input 
    input logic signed [IW-1:0] i_data_x0,
    input logic signed [IW-1:0] i_data_x1,
    input logic signed [IW-1:0] i_data_x2,
    input logic signed [IW-1:0] i_data_x3,
    input logic signed [IW-1:0] i_data_x4,
    input logic signed [IW-1:0] i_data_x5,
    input logic signed [IW-1:0] i_data_x6,
    input logic signed [IW-1:0] i_data_x7,
    
    // enable signal
    input logic          i_enable,

    // 8-point DCT result
    output logic signed [IW:0] r_s1_dct_x0,
    output logic signed [IW:0] r_s1_dct_x1,
    output logic signed [IW:0] r_s1_dct_x2,
    output logic signed [IW:0] r_s1_dct_x3,
    output logic signed [IW:0] r_s1_dct_x4,
    output logic signed [IW:0] r_s1_dct_x5,
    output logic signed [IW:0] r_s1_dct_x6,
    output logic signed [IW:0] r_s1_dct_x7,
	 

    // busy signal
     output logic          o_busy
);

	logic signed [IW:0] s1_dct_x0;
	logic signed [IW:0] s1_dct_x1;
	logic signed [IW:0] s1_dct_x2;
	logic signed [IW:0] s1_dct_x3;
	logic signed [IW:0] s1_dct_x4;
	logic signed [IW:0] s1_dct_x5;
	logic signed [IW:0] s1_dct_x6;
	logic signed [IW:0] s1_dct_x7;	
	
	logic signed [IW:0] w_s1_dct_x0;
	logic signed [IW:0] w_s1_dct_x1;
	logic signed [IW:0] w_s1_dct_x2;
	logic signed [IW:0] w_s1_dct_x3;
	logic signed [IW:0] w_s1_dct_x4;
	logic signed [IW:0] w_s1_dct_x5;
	logic signed [IW:0] w_s1_dct_x6;
	logic signed [IW:0] w_s1_dct_x7;
	
	butterfly_unit #(
        .WIDTH(IW)
    )bf_8i_o9_1(
        .operand_1(i_data_x0),
        .operand_2(i_data_x7),
        .sum       (s1_dct_x0),
        .diff      (s1_dct_x7)
    );

    butterfly_unit #(
        .WIDTH(IW)
    )bf_8i_o9_2(
        .operand_1(i_data_x1),
        .operand_2(i_data_x6),
        .sum       (s1_dct_x1),
        .diff      (s1_dct_x6)
    );

    butterfly_unit #(
        .WIDTH(IW) 
    )bf_8i_o9_3(
        .operand_1(i_data_x2),
        .operand_2(i_data_x5),
        .sum       (s1_dct_x2),
        .diff      (s1_dct_x5)
    );

    butterfly_unit #(
        .WIDTH(IW) 
    )bf_8i_o9_4(
        .operand_1(i_data_x3),
        .operand_2(i_data_x4),
        .sum       (s1_dct_x3),
        .diff      (s1_dct_x4)
    );
	 
	always @(posedge i_clk) begin
        if (~i_rst_n) begin
            w_s1_dct_x0 <= 9'b0;
            w_s1_dct_x1 <= 9'b0;
            w_s1_dct_x2 <= 9'b0;
            w_s1_dct_x3 <= 9'b0;
            w_s1_dct_x4 <= 9'b0;
            w_s1_dct_x5 <= 9'b0;
            w_s1_dct_x6 <= 9'b0;
            w_s1_dct_x7 <= 9'b0;
        end
		else if (i_enable) begin
		    w_s1_dct_x0 <= s1_dct_x0;
		    w_s1_dct_x1 <= s1_dct_x1;
		    w_s1_dct_x2 <= s1_dct_x2;
		    w_s1_dct_x3 <= s1_dct_x3;
		    w_s1_dct_x4 <= s1_dct_x4;
		    w_s1_dct_x5 <= s1_dct_x5;
		    w_s1_dct_x6 <= s1_dct_x6;
		    w_s1_dct_x7 <= s1_dct_x7;
        end
	end

    always_comb begin
        r_s1_dct_x0    = w_s1_dct_x0;
        r_s1_dct_x1    = w_s1_dct_x1;
	    r_s1_dct_x2    = w_s1_dct_x2;
        r_s1_dct_x3    = w_s1_dct_x3;
        r_s1_dct_x4    = w_s1_dct_x4;
        r_s1_dct_x5    = w_s1_dct_x5;
        r_s1_dct_x6    = w_s1_dct_x6;
        r_s1_dct_x7    = w_s1_dct_x7;
    end
endmodule
