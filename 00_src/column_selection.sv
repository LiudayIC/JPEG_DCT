module column_selection (
    input logic [95:0] column1,
    input logic [95:0] column2,
    input logic [95:0] column3,
    input logic [95:0] column4,
    input logic [95:0] column5,
    input logic [95:0] column6,
    input logic [95:0] column7,
    input logic [95:0] column8,

    input logic [3:0] column_cnt,

    output logic [11:0] dct_2d_input_x0,
    output logic [11:0] dct_2d_input_x1,
    output logic [11:0] dct_2d_input_x2,
    output logic [11:0] dct_2d_input_x3,
    output logic [11:0] dct_2d_input_x4,
    output logic [11:0] dct_2d_input_x5,
    output logic [11:0] dct_2d_input_x6,
    output logic [11:0] dct_2d_input_x7
);

logic [95:0] out_column;

always @(*) begin
    case (column_cnt)
        4'd1 : out_column = column1;
        4'd2 : out_column = column2;
        4'd3 : out_column = column3;
        4'd4 : out_column = column4;
        4'd5 : out_column = column5;
        4'd6 : out_column = column6;
        4'd7 : out_column = column7;
        4'd8 : out_column = column8;
        default: begin
            out_column = 95'd0;
        end
    endcase    
end

always @(*)
begin
    dct_2d_input_x0 = out_column[11:0];
    dct_2d_input_x1 = out_column[23:12];
    dct_2d_input_x2 = out_column[35:24];
    dct_2d_input_x3 = out_column[47:36];
    dct_2d_input_x4 = out_column[59:48];
    dct_2d_input_x5 = out_column[71:60];
    dct_2d_input_x6 = out_column[83:72];
    dct_2d_input_x7 = out_column[95:84];
end

endmodule



