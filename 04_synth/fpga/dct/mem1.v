
module mem1
#(parameter DATA_WIDTH=13, parameter ADDR_WIDTH=3)
(
	input [(DATA_WIDTH-1):0] data,
	input [(ADDR_WIDTH-1):0] read_addr1, write_addr,read_addr2,read_addr3,read_addr4,read_addr5,read_addr6, read_addr7, read_addr8
	input we, clk,
	output reg [(DATA_WIDTH-1):0] q1,q2,q3,q4,q5,q6,q7,q8
);

	// Declare the RAM variable
	reg [DATA_WIDTH-1:0] ram [2**ADDR_WIDTH-1:0];

	always @ (posedge clk)
	begin
		// Write
		if (we)
			ram[write_addr] <= data;

		// Read (if read_addr == write_addr, return OLD data).	To return
		// NEW data, use = (blocking write) rather than <= (non-blocking write)
		// in the write assignment.	 NOTE: NEW data may require extra bypass
		// logic around the RAM.
		q1 <= ram[read_addr1];
		q2 <= ram[read_addr2];
		q3 <= ram[read_addr3];
		q4 <= ram[read_addr4];
		q5 <= ram[read_addr5];
		q6 <= ram[read_addr6];
		q7 <= ram[read_addr7];
		q8 <= ram[read_addr8];
		
	end

endmodule
