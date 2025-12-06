module row_dct #(    
    parameter IW = 8,
    parameter STAGE = 4,
    parameter OW = IW + STAGE
)(
    // System clock - Asynchornous reset active low
    input logic i_clk,
    input logic i_rst_n,

    // 8 - point input 
    input logic signed [IW - 1:0] i_data_x0,
    input logic signed [IW - 1:0] i_data_x1,
    input logic signed [IW - 1:0] i_data_x2,
    input logic signed [IW - 1:0] i_data_x3,
    input logic signed [IW - 1:0] i_data_x4,
    input logic signed [IW - 1:0] i_data_x5,
    input logic signed [IW - 1:0] i_data_x6,
    input logic signed [IW - 1:0] i_data_x7,
    
    // enable signal
    input logic          i_enable,

    // 8-point DCT result
    output logic signed [OW*8 - 1 :0] i_column0,
    output logic signed [OW*8 - 1 :0] i_column1,
    output logic signed [OW*8 - 1 :0] i_column2,
    output logic signed [OW*8 - 1 :0] i_column3,
    output logic signed [OW*8 - 1 :0] i_column4,
    output logic signed [OW*8 - 1 :0] i_column5,
    output logic signed [OW*8 - 1 :0] i_column6,
    output logic signed [OW*8 - 1 :0] i_column7,

    // busy signal
    output logic          o_dct_rdy,
    output logic          column_enable,
    output logic [15:0]    block_cnt,
    output logic [3:0]     o_column_cnt
); 
    logic signed [OW - 1:0] row_dct_x0;
	logic signed [OW - 1:0] row_dct_x1;
	logic signed [OW - 1:0] row_dct_x2;
	logic signed [OW - 1:0] row_dct_x3;
	logic signed [OW - 1:0] row_dct_x4;
	logic signed [OW - 1:0] row_dct_x5;
	logic signed [OW - 1:0] row_dct_x6;
	logic signed [OW - 1:0] row_dct_x7;

    logic [2:0]  dct_1d_cnt;
    logic [3:0]  column_cnt;
    logic [31:0] pixel_in_cnt;
    logic stall;
    logic we;
    logic tf_complete;
    logic fifo_read;
    logic enable;
    logic [7:0] main_cnt;
    logic nxt_blk;

top_dct_1d row(
    .i_data_x0(i_data_x0),
    .i_data_x1(i_data_x1),
    .i_data_x2(i_data_x2),
    .i_data_x3(i_data_x3),
    .i_data_x4(i_data_x4),
    .i_data_x5(i_data_x5),
    .i_data_x6(i_data_x6),
    .i_data_x7(i_data_x7),
    .i_clk(i_clk),
    .i_rst_n(i_rst_n),
    .i_enable(enable & ~stall),
    .o_dct_x0(row_dct_x0),
    .o_dct_x1(row_dct_x1),
    .o_dct_x2(row_dct_x2),
    .o_dct_x3(row_dct_x3),
    .o_dct_x4(row_dct_x4),
    .o_dct_x5(row_dct_x5),
    .o_dct_x6(row_dct_x6),
    .o_dct_x7(row_dct_x7),
    .o_busy(o_busy)
);

always @(posedge i_clk or negedge i_rst_n) begin
    if (~i_rst_n) enable <= 1'b0;
    else if (i_enable) enable <= 1'b1;
    else if (main_cnt == 32'd29) enable <= 1'b0;
    else enable <= enable;
end

always @(posedge i_clk or negedge i_rst_n) begin
    if (~i_rst_n) block_cnt <= 16'b0;
    else if (i_enable)  block_cnt <= 16'd1;
    else if (block_cnt == 16'd8) block_cnt <= block_cnt;
    else block_cnt <= block_cnt + 1'b1;
end


always@(posedge i_clk or negedge i_rst_n) begin
    if (~i_rst_n) stall <= 1'b0;
    else if (main_cnt == 5'd30) stall <= 1'b1;
    else if (i_enable) stall <= 1'b0;
    else stall <= stall;
end


always @(posedge i_clk or negedge i_rst_n) begin
    if (~i_rst_n) main_cnt <= 1'b0;
    else if (i_enable) main_cnt <= 1'b1;
    else if (main_cnt == 32'd30) main_cnt <= 32'd0;
    else if (enable)  main_cnt <= main_cnt + 1'b1;
end

assign fifo_read = main_cnt >= 1 && main_cnt <= 8 ? 1'b1 : 1'b0;
assign tf_complete = main_cnt == 5'd30 ? 1'b1 : 1'b0;



always @(posedge i_clk or negedge i_rst_n) begin
    if (~i_rst_n)
        dct_1d_cnt <= 4'd0;
    else if (main_cnt == 32'd6)
        dct_1d_cnt <= 4'd0;
    else if (we)
        dct_1d_cnt <= dct_1d_cnt + 1'b1;
end


always @(posedge i_clk or negedge i_rst_n) begin
       if (~i_rst_n)
        column_cnt <= 4'd0;
    else if (main_cnt > 32'd14 & main_cnt < 32'd23)
        column_cnt <= column_cnt + 1'b1;
    else column_cnt <= 4'd0;
end 




assign o_column_cnt = column_cnt;
assign we = main_cnt >= 7 && main_cnt < 15 ? 1'b1 : 1'b0;
assign nxt_blk = pixel_in_cnt == 31'd18 ? 1'b1 : 1'b0;
assign o_dct_rdy = stall;

mem0 m0(
    .data(row_dct_x0),
    .write_addr(dct_1d_cnt),
    .re(1'b1),
    .we(we),
    .clk(i_clk),
    .q(i_column0)
);

mem1 m1(
    .data(row_dct_x1),
    .write_addr(dct_1d_cnt),
    .re(1'b1),
    .we(we),
    .clk(i_clk),
    .q(i_column1)
);

mem2 m2(
    .data(row_dct_x2),
    .write_addr(dct_1d_cnt),
    .re(1'b1),
    .we(we),
    .clk(i_clk),
    .q(i_column2)
);

mem3 m3(
    .data(row_dct_x3),
    .write_addr(dct_1d_cnt),
    .re(1'b1),
    .we(we),
    .clk(i_clk),
    .q(i_column3)
);


mem4 m4(
    .data(row_dct_x4),
    .write_addr(dct_1d_cnt),
    .re(1'b1),
    .we(we),
    .clk(i_clk),
    .q(i_column4)
);


mem5 m5(
    .data(row_dct_x5),
    .write_addr(dct_1d_cnt),
    .re(1'b1),
    .we(we),
    .clk(i_clk),
    .q(i_column5)
);

mem6 m6(
    .data(row_dct_x6),
    .write_addr(dct_1d_cnt),
    .re(1'b1),
    .we(we),
    .clk(i_clk),
    .q(i_column6)
);

mem7 m7(
    .data(row_dct_x7),
    .write_addr(dct_1d_cnt),
    .re(1'b1),
    .we(we),
    .clk(i_clk),
    .q(i_column7)
);

endmodule