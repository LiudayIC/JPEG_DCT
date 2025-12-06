	module mul_diag(
  input  logic signed [11:0] x0,x1,x2,x3,x4,x5,x6,x7,
  output logic signed [11:0] o0,o1,o2,o3,o4,o5,o6,o7
);
reg signed [17:0] r0,r1,r2,r3,r4,r5,r6,r7;

always_comb begin
    r0 = ( ((x0 << 5) + (x0 <<< 6) - (x0 << 2) - (x0))  >>> 8); // 8
    r1 = ( ((x1 << 6)  - (x1 << 2)) >>> 8) ;							 // 18
    r2 = ( ((x2 << 6)  - (x2 << 3) + (x2) ) >>>8);					 // 20
    r3 = ( ((x3 << 6)  - (x3 << 2)) >>> 8) ;							 // 18
    r4 = ( ((x4 << 5) + (x4 << 6) - (x4 << 2) - (x4))  >>> 8) ; //8
    r5 = ( ((x5 << 6)  - (x5 << 2)) >>> 8) ;							 //18
    r6 = ( ((x6 << 6)  - (x6 << 3) + (x6) ) >>>8);					 //20
    r7 = ( ((x7 << 6)  - (x7 << 2)) >>> 8) ;							 //18
end

always_comb begin
    o0 = r0;
    o1 = r1;
    o2 = r2;
    o3 = r3;
    o4 = r4;
    o5 = r5;
    o6 = r6;
    o7 = r7;
end
endmodule