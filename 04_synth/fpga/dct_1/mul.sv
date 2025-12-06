// a * 1/sqrt8 = a * 0.3535 = (a * (0.3535 * 256)) >> 8 = (a * 91) >> 8
// 91  = 32 + 64 - 4 - 1 
function  logic  [11:0] mul_inv_sqrt20;
    input logic  [11:0] operand;
reg signed [18:0] add1,sub;
//sub  = $signed({operand,{6{1'b0}}}) - $signed({operand,{3{1'b0}}});
//add1 = (sub) + (operand);
//mul_inv_sqrt20 = $signed(add1[17:8]);
sub  = ({operand,{6{1'b0}}}) - ({{3{operand[11]}},operand,{3{1'b0}}}); 
add1 = sub + {{7{operand[11]}},operand};    // bit allign , 19b + 19b
mul_inv_sqrt20 = {add1[18],add1[18:8]};     // add1 >>> 8

endfunction


// a * 1/sqrt18 = a * 0.2357 = (a * (0.2357 * 256)) >> 8 = (a * 60) >> 8
// 60 = 64 - 4
function  logic  [11:0] mul_inv_sqrt18;
    input logic  [11:0] operand;
logic signed [18:0] add1;
// add1 = $signed({operand,{6{1'b0}}}) - $signed({operand,{2{1'b0}}});
add1 = {operand,{6{1'b0}}} - {{4{operand[11]}}, operand, {2{1'b0}}};
mul_inv_sqrt18 = {add1[18],add1[18:8]};
//mul_inv_sqrt18 = $signed(add1[17:8]);
endfunction

// a * 1/sqrt20 = a * 0.2236 = (a * (0.2236 * 256)) >> 8 = (a * 57) >> 8
// 57 = 64 - 8 + 1
function  logic   [11:0] mul_inv_sqrt8;
    input logic   [11:0] operand;
logic signed [18:0] add1,add2,sub1;
//add1 = $signed({operand,{6{1'b0}}}) + $signed({operand,{5{1'b0}}});
//add2 = operand + $signed({operand,{2{1'b0}}});
add1 = ({operand,{6{1'b0}}}) + {{operand[11]},operand,{5{1'b0}}};
add2 = operand + {{4{operand[11]}}, operand, {2{1'b0}}};
sub1 = add1 - add2;
mul_inv_sqrt8 = {sub1[18],sub1[18:8]};
endfunction
