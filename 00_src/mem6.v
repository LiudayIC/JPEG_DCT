
module mem6
#(parameter DATA_WIDTH=12, parameter ADDR_WIDTH=3)
(
	input [(DATA_WIDTH-1):0] data,
	input [(ADDR_WIDTH-1):0] write_addr,
	input re,
	input we, clk,
	output reg [(DATA_WIDTH*8-1):0] q
);

	// Declare the RAM variable
	reg [DATA_WIDTH-1:0] ram6 [2**ADDR_WIDTH-1:0];
	reg [3:0] addr1,addr2,addr3,addr4,addr5,addr6,addr7,addr0;

	always@(*) begin
		if (re) begin
			addr1 = 4'd1;
			addr2 = 4'd2;
			addr3 = 4'd3;
			addr4 = 4'd4;
			addr5 = 4'd5;
			addr6 = 4'd6;
			addr7 = 4'd7;
			addr0 = 4'd0;
		end 
		else  begin
			addr1 = 4'd0;
			addr2 = 4'd0;
			addr3 = 4'd0;
			addr4 = 4'd0;
			addr5 = 4'd0;
			addr6 = 4'd0;
			addr7 = 4'd0;
			addr0 = 4'd0;
		end
	end


	always @ (posedge clk)
	begin
		// Write
		if (we)
			ram6[write_addr] <= data;

		// Read (if read_addr == write_addr, return OLD data).	To return
		// NEW data, use = (blocking write) rather than <= (non-blocking write)
		// in the write assignment.	 NOTE: NEW data may require extra bypass
		// logic around the ram6.
			q <= {ram6[addr7], ram6[addr6], ram6[addr5], ram6[addr4], ram6[addr3], ram6[addr2], ram6[addr1], ram6[addr0]};	
		
	end

endmodule