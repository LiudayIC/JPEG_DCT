
module dct_1d #(    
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
    output logic signed [OW-1:0] o_dct_x0,
    output logic signed [OW-1:0] o_dct_x1,
    output logic signed [OW-1:0] o_dct_x2,
    output logic signed [OW-1:0] o_dct_x3,
    output logic signed [OW-1:0] o_dct_x4,
    output logic signed [OW-1:0] o_dct_x5,
    output logic signed [OW-1:0] o_dct_x6,
    output logic signed [OW-1:0] o_dct_x7,

    // busy signal
    output logic          o_busy
);

// Internal Signals

// Stage 1 - Butterfly Result
logic signed [IW:0] stage1_bu_0;
logic signed [IW:0] stage1_bu_1;
logic signed [IW:0] stage1_bu_2;
logic signed [IW:0] stage1_bu_3;
logic signed [IW:0] stage1_bu_4;
logic signed [IW:0] stage1_bu_5;
logic signed [IW:0] stage1_bu_6;
logic signed [IW:0] stage1_bu_7;

// Stage 2 - Butterfly Result 
logic signed [IW+1:0] stage2_bu_0;
logic signed [IW+1:0] stage2_bu_1;
logic signed [IW+1:0] stage2_bu_2;
logic signed [IW+1:0] stage2_bu_3;
logic signed [IW+1:0] stage2_bu_4;
logic signed [IW+1:0] stage2_bu_5;
logic signed [IW+1:0] stage2_bu_6;
logic signed [IW+1:0] stage2_bu_7;

logic signed [IW+2:0] post_stage2_mul_2;
logic signed [IW+2:0] post_stage2_mul_3;
logic signed [IW+2:0] post_stage2_mul_4;
logic signed [IW+2:0] post_stage2_mul_5;
logic signed [IW+2:0] post_stage2_mul_6;
logic signed [IW+2:0] post_stage2_mul_7;

// Stage 3 - Butterfly and Mul
logic signed [IW+3:0] stage3_result_1;
logic signed [IW+3:0] stage3_result_2;
logic signed [IW+3:0] stage3_result_3;
logic signed [IW+3:0] stage3_result_4;
logic signed [IW+3:0] stage3_result_5;
logic signed [IW+3:0] stage3_result_6;
logic signed [IW+3:0] stage3_result_7;

// Stage 4 - Multiply diag mtrx
logic signed [IW+3:0] stage4_result_0;
logic signed [IW+3:0] stage4_result_1;
logic signed [IW+3:0] stage4_result_2;
logic signed [IW+3:0] stage4_result_3;
logic signed [IW+3:0] stage4_result_4;
logic signed [IW+3:0] stage4_result_5;    
logic signed [IW+3:0] stage4_result_6;
logic signed [IW+3:0] stage4_result_7;

logic signed [OW - 1:0] r_stage4_result_0;
logic signed [OW - 1:0] r_stage4_result_1;
logic signed [OW - 1:0] r_stage4_result_2;
logic signed [OW - 1:0] r_stage4_result_3;
logic signed [OW - 1:0] r_stage4_result_4;
logic signed [OW - 1:0] r_stage4_result_5;    
logic signed [OW - 1:0] r_stage4_result_6;
logic signed [OW - 1:0] r_stage4_result_7;

logic signed [IW+3:0] temp4_result_0;
logic signed [IW+3:0] temp4_result_1;
logic signed [IW+3:0] temp4_result_2;
logic signed [IW+3:0] temp4_result_3;
logic signed [IW+3:0] temp4_result_4;
logic signed [IW+3:0] temp4_result_5;    
logic signed [IW+3:0] temp4_result_6;
logic signed [IW+3:0] temp4_result_7;
//
    // Stage 1 calculation
            //butterfly_unit#(.WIDTH(IW))(i_data_x0, i_data_x7, stage1_bu_0, stage1_bu_7);
            //butterfly_unit#(.WIDTH(IW))(i_data_x1, i_data_x6, stage1_bu_1, stage1_bu_6);
            //butterfly_unit#(.WIDTH(IW))(i_data_x2, i_data_x5, stage1_bu_2, stage1_bu_5);
            //butterfly_unit#(.WIDTH(IW))(i_data_x3, i_data_x4, stage1_bu_3, stage1_bu_4);

    butterfly_unit #(
        .WIDTH(IW)
    )bf_8i_o9_1(
        .operand_1(i_data_x0),
        .operand_2(i_data_x7),
        .sum       (stage1_bu_0),
        .diff      (stage1_bu_7)
    );

    butterfly_unit #(
        .WIDTH(IW)
    )bf_8i_o9_2(
        .operand_1(i_data_x1),
        .operand_2(i_data_x6),
        .sum       (stage1_bu_1),
        .diff      (stage1_bu_6)
    );

    butterfly_unit #(
        .WIDTH(IW) 
    )bf_8i_o9_3(
        .operand_1(i_data_x2),
        .operand_2(i_data_x5),
        .sum       (stage1_bu_2),
        .diff      (stage1_bu_5)
    );

    butterfly_unit #(
        .WIDTH(IW) 
    )bf_8i_o9_4(
        .operand_1(i_data_x3),
        .operand_2(i_data_x4),
        .sum       (stage1_bu_3),
        .diff      (stage1_bu_4)
    );
	 
    // Stage 2 calculation
            //butterfly_unit#(.WIDTH(IW + 2))(stage1_bu_0, stage1_bu_3, stage2_bu_0, stage2_bu_3);
            //butterfly_unit#(.WIDTH(IW + 2))(stage1_bu_1, stage1_bu_2, stage2_bu_1, stage1_bu_2);
            //butterfly_unit#(.WIDTH(IW + 2))(bu_stage1_4, bu_stage1_5, stage2_bu_5, stage2_bu_4);
            //butterfly_unit#(.WIDTH(IW + 2))(bu_stage1_6, bu_stage1_7, stage2_bu_6, stage2_bu_7);

    butterfly_unit #(
        .WIDTH(IW + 1) 
    )bf_9i_10o_1(
        .operand_1(stage1_bu_0),
        .operand_2(stage1_bu_3),
        .sum       (stage2_bu_0),
        .diff      (stage2_bu_3)
    );

    butterfly_unit #(
        .WIDTH(IW + 1) 
    )bf_9i_10o_2(
        .operand_1(stage1_bu_1),
        .operand_2(stage1_bu_2),
        .sum       (stage2_bu_1),
        .diff      (stage2_bu_2)
    );

    butterfly_unit #(
        .WIDTH(IW + 1) 
    )bf_9i_10o_3(
        .operand_1(stage1_bu_5),
        .operand_2(stage1_bu_4),
        .sum       (stage2_bu_5),
        .diff      (stage2_bu_4)
    );

    butterfly_unit #(
        .WIDTH(IW + 1) 
    )bf_9i_10o_4(
        .operand_1(stage1_bu_7),
        .operand_2(stage1_bu_6),
        .sum       (stage2_bu_7),
        .diff      (stage2_bu_6)
    );

// Multiply by 2
always_comb begin
    post_stage2_mul_2 = stage2_bu_2 << 1;
    post_stage2_mul_3 = stage2_bu_3 << 1;
    post_stage2_mul_4 = stage2_bu_4 << 1;
    post_stage2_mul_5 = stage2_bu_5 << 1;
    post_stage2_mul_6 = stage2_bu_6 << 1;
    post_stage2_mul_7 = stage2_bu_7 << 1;
end

logic signed [IW+3:0] temp;
logic signed [IW+3:0] stage3_result_0;

// Stage 3 calculation
  assign  stage3_result_0     = stage2_bu_0 + stage2_bu_1;
  assign  stage3_result_4     = stage2_bu_0 - stage2_bu_1;
  assign  stage3_result_2     = stage2_bu_2 + post_stage2_mul_3;
  assign  stage3_result_6     = stage2_bu_3 - post_stage2_mul_2;
  assign  stage3_result_7     = post_stage2_mul_4 - stage1_bu_6;
  assign  stage3_result_3     = stage1_bu_7 - post_stage2_mul_5;
  assign  stage3_result_5     = stage1_bu_4 + post_stage2_mul_6;
  assign  stage3_result_1     = stage1_bu_5 + post_stage2_mul_7;

// Stage 4 calculation

  assign  temp4_result_0 = mul_inv_sqrt8 (stage3_result_0);
  assign  temp4_result_1 = mul_inv_sqrt18(stage3_result_1);
  assign  temp4_result_2 = mul_inv_sqrt20(stage3_result_2);
  assign  temp4_result_3 = mul_inv_sqrt18(stage3_result_3);
  assign  temp4_result_4 = mul_inv_sqrt8 (stage3_result_4);
  assign  temp4_result_5 = mul_inv_sqrt18(stage3_result_5);
  assign  temp4_result_6 = mul_inv_sqrt20(stage3_result_6);
  assign  temp4_result_7 = mul_inv_sqrt18(stage3_result_7);

mul_diag shift_operation(
    .x0(stage3_result_0),
    .x1(stage3_result_1),
    .x2(stage3_result_2),
    .x3(stage3_result_3),
    .x4(stage3_result_4),
    .x5(stage3_result_5),
    .x6(stage3_result_6),
    .x7(stage3_result_7),
    .o0(stage4_result_0),
    .o1(stage4_result_1),
    .o2(stage4_result_2),
    .o3(stage4_result_3),
    .o4(stage4_result_4),
    .o5(stage4_result_5),
    .o6(stage4_result_6),
    .o7(stage4_result_7)
);


always @(posedge i_clk) begin
    if (~i_rst_n) begin
         r_stage4_result_0 <= 12'd0;  
         r_stage4_result_1 <= 12'd0; 
         r_stage4_result_2 <= 12'd0; 
         r_stage4_result_3 <= 12'd0;
         r_stage4_result_4 <= 12'd0;
         r_stage4_result_5 <= 12'd0;    
         r_stage4_result_6 <= 12'd0;
         r_stage4_result_7 <= 12'd0;
    end
    else begin  
         r_stage4_result_0 <= stage4_result_0; 
         r_stage4_result_1 <= stage4_result_1; 
         r_stage4_result_2 <= stage4_result_2;
         r_stage4_result_3 <= stage4_result_3;
         r_stage4_result_4 <= stage4_result_4;
         r_stage4_result_5 <= stage4_result_5;
         r_stage4_result_6 <= stage4_result_6;
         r_stage4_result_7 <= stage4_result_7;
    end
end


// Output 
always_comb begin
    o_dct_x0 = r_stage4_result_0;
    o_dct_x1 = r_stage4_result_1;
    o_dct_x2 = r_stage4_result_2;
    o_dct_x3 = r_stage4_result_3;
    o_dct_x4 = r_stage4_result_4;
    o_dct_x5 = r_stage4_result_5;
    o_dct_x6 = r_stage4_result_6;
    o_dct_x7 = r_stage4_result_7;
end

endmodule