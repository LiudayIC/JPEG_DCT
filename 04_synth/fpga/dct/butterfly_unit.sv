module butterfly_unit #(
    parameter WIDTH = 8
) (
    input  logic signed [WIDTH - 1:0] operand_1, operand_2,
    output logic signed [WIDTH : 0]   sum, diff
);
  assign  sum   = operand_1 + operand_2;
  assign  diff  = operand_1 - operand_2; 
endmodule

