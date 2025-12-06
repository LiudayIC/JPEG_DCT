module top_dct_1d #(    
    parameter IW = 8,
    parameter STAGE = 4,
    parameter OW = IW + STAGE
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
    output logic signed [OW - 1:0] o_dct_x0,
    output logic signed [OW - 1:0] o_dct_x1,
    output logic signed [OW - 1:0] o_dct_x2,
    output logic signed [OW - 1:0] o_dct_x3,
    output logic signed [OW - 1:0] o_dct_x4,
    output logic signed [OW - 1:0] o_dct_x5,
    output logic signed [OW - 1:0] o_dct_x6,
    output logic signed [OW - 1:0] o_dct_x7,

    // busy signal
    output logic          o_busy
);

logic [4:0] stage_enable;

    wire [IW + 1:0] r_s2_dct_x0;
    wire [IW + 1:0] r_s2_dct_x1;
    wire [IW + 1:0] r_s2_dct_x2;
    wire [IW + 1:0] r_s2_dct_x3;
    wire [IW + 1:0] r_s2_dct_x4;
    wire [IW + 1:0] r_s2_dct_x5;
    wire [IW + 1:0] r_s2_dct_x6;
    wire [IW + 1:0] r_s2_dct_x7;
	 
   wire  [IW :0] r_s2_s1_dct_x4;
   wire  [IW :0] r_s2_s1_dct_x5;
   wire  [IW :0] r_s2_s1_dct_x6;
   wire  [IW :0] r_s2_s1_dct_x7;

    wire [IW:0] r_s1_dct_x0; 
    wire [IW:0] r_s1_dct_x1;
    wire [IW:0] r_s1_dct_x2;
    wire [IW:0] r_s1_dct_x3;
    wire [IW:0] r_s1_dct_x4;
    wire [IW:0] r_s1_dct_x5;
    wire [IW:0] r_s1_dct_x6;
    wire [IW:0] r_s1_dct_x7;

    wire [IW + 3:0] r_s3_dct_x0; 
    wire [IW + 3:0] r_s3_dct_x1;
    wire [IW + 3:0] r_s3_dct_x2;
    wire [IW + 3:0] r_s3_dct_x3;
    wire [IW + 3:0] r_s3_dct_x4;
    wire [IW + 3:0] r_s3_dct_x5;
    wire [IW + 3:0] r_s3_dct_x6;
    wire [IW + 3:0] r_s3_dct_x7;

    wire [IW + 10:0] r_s4_dct_x0_1;
    wire [IW + 10:0] r_s4_dct_x0_2;
    wire [IW + 10:0] r_s4_dct_x1;
    wire [IW + 10:0] r_s4_dct_x2;
    wire [IW + 10:0] r_s4_dct_x3;
    wire [IW + 10:0] r_s4_dct_x4_1;
    wire [IW + 10:0] r_s4_dct_x4_2;
    wire [IW + 10:0] r_s4_dct_x5;
    wire [IW + 10:0] r_s4_dct_x6;
    wire [IW + 10:0] r_s4_dct_x7;

    wire [IW + 3:0] r_s4_s3_dct_x2;
    wire [IW + 3:0] r_s4_s3_dct_x6;
   
stage1_dct #(
    .IW(IW)
) u_stage1_dct (
    .i_clk        (i_clk),
    .i_rst_n      (i_rst_n),
	 
    .i_data_x0    (i_data_x0),
    .i_data_x1    (i_data_x1),
    .i_data_x2    (i_data_x2),
    .i_data_x3    (i_data_x3),
    .i_data_x4    (i_data_x4),
    .i_data_x5    (i_data_x5),
    .i_data_x6    (i_data_x6),
    .i_data_x7    (i_data_x7),
	 
    .i_enable     (i_enable),

    .r_s1_dct_x0  (r_s1_dct_x0),
    .r_s1_dct_x1  (r_s1_dct_x1),
    .r_s1_dct_x2  (r_s1_dct_x2),
    .r_s1_dct_x3  (r_s1_dct_x3),
    .r_s1_dct_x4  (r_s1_dct_x4),
    .r_s1_dct_x5  (r_s1_dct_x5),
    .r_s1_dct_x6  (r_s1_dct_x6),
    .r_s1_dct_x7  (r_s1_dct_x7)
);

    

stage2_dct #(
    .IW(IW + 1)
) u_stage2_dct (
    .i_clk        (i_clk),
    .i_rst_n      (i_rst_n),

    .r_s1_dct_x0  (r_s1_dct_x0),
    .r_s1_dct_x1  (r_s1_dct_x1),
    .r_s1_dct_x2  (r_s1_dct_x2),
    .r_s1_dct_x3  (r_s1_dct_x3),
    .r_s1_dct_x4  (r_s1_dct_x4),
    .r_s1_dct_x5  (r_s1_dct_x5),
    .r_s1_dct_x6  (r_s1_dct_x6),
    .r_s1_dct_x7  (r_s1_dct_x7),

    .i_enable     (i_enable),

    .r_s2_dct_x0  (r_s2_dct_x0),
    .r_s2_dct_x1  (r_s2_dct_x1),
    .r_s2_dct_x2  (r_s2_dct_x2),
    .r_s2_dct_x3  (r_s2_dct_x3),
    .r_s2_dct_x4  (r_s2_dct_x4),
    .r_s2_dct_x5  (r_s2_dct_x5),
    .r_s2_dct_x6  (r_s2_dct_x6),
    .r_s2_dct_x7  (r_s2_dct_x7),
	 
	 .r_s2_s1_dct_x4 (r_s2_s1_dct_x4),
    .r_s2_s1_dct_x5 (r_s2_s1_dct_x5),
    .r_s2_s1_dct_x6 (r_s2_s1_dct_x6),
    .r_s2_s1_dct_x7 (r_s2_s1_dct_x7)
);

    

stage3_dct #(
    .IW(IW + 2)
) u_stage3_dct (
    .i_clk            (i_clk),
    .i_rst_n          (i_rst_n),

    .r_s2_dct_x0      (r_s2_dct_x0),
    .r_s2_dct_x1      (r_s2_dct_x1),
    .r_s2_dct_x2      (r_s2_dct_x2),
    .r_s2_dct_x3      (r_s2_dct_x3),
    .r_s2_dct_x4      (r_s2_dct_x4),
    .r_s2_dct_x5      (r_s2_dct_x5),
    .r_s2_dct_x6      (r_s2_dct_x6),
    .r_s2_dct_x7      (r_s2_dct_x7),

    .r_s2_s1_dct_x4   (r_s2_s1_dct_x4),
    .r_s2_s1_dct_x5   (r_s2_s1_dct_x5),
    .r_s2_s1_dct_x6   (r_s2_s1_dct_x6),
    .r_s2_s1_dct_x7   (r_s2_s1_dct_x7),

    .i_enable         (i_enable),

    .r_s3_dct_x0      (r_s3_dct_x0),
    .r_s3_dct_x1      (r_s3_dct_x1),
    .r_s3_dct_x2      (r_s3_dct_x2),
    .r_s3_dct_x3      (r_s3_dct_x3),
    .r_s3_dct_x4      (r_s3_dct_x4),
    .r_s3_dct_x5      (r_s3_dct_x5),
    .r_s3_dct_x6      (r_s3_dct_x6),
    .r_s3_dct_x7      (r_s3_dct_x7),

    .o_busy           (o_busy)
);



stage4_dct #(
    .IW(IW + 4)
) u_stage4_dct (
    .i_clk             (i_clk),
    .i_rst_n           (i_rst_n),

    .r_s3_dct_x0       (r_s3_dct_x0),
    .r_s3_dct_x1       (r_s3_dct_x1),
    .r_s3_dct_x2       (r_s3_dct_x2),
    .r_s3_dct_x3       (r_s3_dct_x3),
    .r_s3_dct_x4       (r_s3_dct_x4),
    .r_s3_dct_x5       (r_s3_dct_x5),
    .r_s3_dct_x6       (r_s3_dct_x6),
    .r_s3_dct_x7       (r_s3_dct_x7),

    .i_enable          (i_enable),

    .r_s4_dct_x0_1     (r_s4_dct_x0_1),
    .r_s4_dct_x0_2     (r_s4_dct_x0_2),
    .r_s4_dct_x1       (r_s4_dct_x1),
    .r_s4_dct_x2       (r_s4_dct_x2),
    .r_s4_dct_x3       (r_s4_dct_x3),
    .r_s4_dct_x4_1     (r_s4_dct_x4_1),
    .r_s4_dct_x4_2     (r_s4_dct_x4_2),
    .r_s4_dct_x5       (r_s4_dct_x5),
    .r_s4_dct_x6       (r_s4_dct_x6),
    .r_s4_dct_x7       (r_s4_dct_x7),

    .r_s4_s3_dct_x2    (r_s4_s3_dct_x2),
    .r_s4_s3_dct_x6    (r_s4_s3_dct_x6)
);



stage5_dct #(
    .IW(IW + 5)
) u_stage5_dct (
    .i_clk             (i_clk),
    .i_rst_n           (i_rst_n),

    .r_s4_dct_x0_1     (r_s4_dct_x0_1),
    .r_s4_dct_x0_2     (r_s4_dct_x0_2),
    .r_s4_dct_x1       (r_s4_dct_x1),
    .r_s4_dct_x2       (r_s4_dct_x2),
    .r_s4_dct_x3       (r_s4_dct_x3),
    .r_s4_dct_x4_1     (r_s4_dct_x4_1),
    .r_s4_dct_x4_2     (r_s4_dct_x4_2),
    .r_s4_dct_x5       (r_s4_dct_x5),
    .r_s4_dct_x6       (r_s4_dct_x6),
    .r_s4_dct_x7       (r_s4_dct_x7),
    .r_s4_s3_dct_x2    (r_s4_s3_dct_x2),
    .r_s4_s3_dct_x6    (r_s4_s3_dct_x6),

    .i_enable          (i_enable),

    .r_s5_dct_x0       (o_dct_x0),
    .r_s5_dct_x1       (o_dct_x1),
    .r_s5_dct_x2       (o_dct_x2),
    .r_s5_dct_x3       (o_dct_x3),
    .r_s5_dct_x4       (o_dct_x4),
    .r_s5_dct_x5       (o_dct_x5),
    .r_s5_dct_x6       (o_dct_x6),
    .r_s5_dct_x7       (o_dct_x7)
);

endmodule