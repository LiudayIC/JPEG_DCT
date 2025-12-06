module tb_dct ();

  parameter N = 8;
  parameter NUM_VECTORS = 100;

  reg clk;
  reg signed [7:0] i_data [0:N-1];
  wire signed [11:0] o_data [0:N-1];  // Example DUT output
  reg signed [15:0] input_mem [0:NUM_VECTORS-1][0:N-1];
  reg signed [31:0] golden_mem [0:NUM_VECTORS-1][0:N-1];
  wire [3:0] o_column_cnt, column_cnt_col_dct;
  wire [15:0] block_cnt;
  wire [63:0] block_out;
  logic i_enable;

  wire [95:0] o_dct_1d_x0;
  wire [95:0] o_dct_1d_x1;
  wire [95:0] o_dct_1d_x2;
  wire [95:0] o_dct_1d_x3;
  wire [95:0] o_dct_1d_x4;
  wire [95:0] o_dct_1d_x5;
  wire [95:0] o_dct_1d_x6;
  wire [95:0] o_dct_1d_x7;

  wire [11:0] dct_2d_input_x0;
  wire [11:0] dct_2d_input_x1;
  wire [11:0] dct_2d_input_x2;
  wire [11:0] dct_2d_input_x3;
  wire [11:0] dct_2d_input_x4;
  wire [11:0] dct_2d_input_x5;
  wire [11:0] dct_2d_input_x6;
  wire [11:0] dct_2d_input_x7;

  wire [15:0] dct_2d_output_x0;
  wire [15:0] dct_2d_output_x1;
  wire [15:0] dct_2d_output_x2;
  wire [15:0] dct_2d_output_x3;
  wire [15:0] dct_2d_output_x4;
  wire [15:0] dct_2d_output_x5;
  wire [15:0] dct_2d_output_x6;
  wire [15:0] dct_2d_output_x7;

  logic i_rst_n;

  integer i, j, errors,cnt;

  // Instantiate your DCT DUT
  img_mem_input u_img_mem(
    .addr(block_cnt),
    .clk(clk),
    .q (block_out)
  );

 	row_dct dut(
	  .i_data_x0(block_out [63:56]),
    .i_data_x1(block_out [55:48]),
    .i_data_x2(block_out [47:40]),
    .i_data_x3(block_out [39:32]),
    .i_data_x4(block_out [31:24]),
    .i_data_x5(block_out [23:16]),
    .i_data_x6(block_out [15:8]),
    .i_data_x7(block_out [7:0]),
    .i_clk(clk),
    .i_rst_n(i_rst_n),
    .i_enable(i_enable),
    .i_column0 (o_dct_1d_x0),
    .i_column1 (o_dct_1d_x1),
    .i_column2 (o_dct_1d_x2),
    .i_column3 (o_dct_1d_x3),
    .i_column4 (o_dct_1d_x4),
    .i_column5 (o_dct_1d_x5),
    .i_column6 (o_dct_1d_x6),
    .i_column7 (o_dct_1d_x7),
    .o_dct_rdy(o_busy),
    .block_cnt (block_cnt),
    .o_column_cnt(o_column_cnt)
	);
	
	column_selection u_col_sel(
		.column1  (o_dct_1d_x0), 
		.column2	(o_dct_1d_x1),
		.column3	(o_dct_1d_x2),
		.column4	(o_dct_1d_x3),
		.column5	(o_dct_1d_x4),
		.column6	(o_dct_1d_x5),
		.column7  (o_dct_1d_x6),
		.column8	(o_dct_1d_x7),
		
		.column_cnt(o_column_cnt),
		
		.dct_2d_input_x0(dct_2d_input_x0),
		.dct_2d_input_x1(dct_2d_input_x1),
		.dct_2d_input_x2(dct_2d_input_x2),
		.dct_2d_input_x3(dct_2d_input_x3),
		.dct_2d_input_x4(dct_2d_input_x4),
		.dct_2d_input_x5(dct_2d_input_x5),
		.dct_2d_input_x6(dct_2d_input_x6),
		.dct_2d_input_x7(dct_2d_input_x7)
	);

  top_dct_1d#(
    .IW(12),
    .STAGE(4)
  )dct_1d_colum(
    .i_data_x0(dct_2d_input_x0),
    .i_data_x1(dct_2d_input_x1),
    .i_data_x2(dct_2d_input_x2),
    .i_data_x3(dct_2d_input_x3),
    .i_data_x4(dct_2d_input_x4),
    .i_data_x5(dct_2d_input_x5),
    .i_data_x6(dct_2d_input_x6),
    .i_data_x7(dct_2d_input_x7),
    .i_clk(clk),
    .i_rst_n(i_rst_n),
    .i_enable(1'b1),
    .o_dct_x0(dct_2d_output_x0),
    .o_dct_x1(dct_2d_output_x1),
    .o_dct_x2(dct_2d_output_x2),
    .o_dct_x3(dct_2d_output_x3),
    .o_dct_x4(dct_2d_output_x4),
    .o_dct_x5(dct_2d_output_x5),
    .o_dct_x6(dct_2d_output_x6),
    .o_dct_x7(dct_2d_output_x7),
    .o_busy(o_busy)
);
	
  initial begin
    $dumpfile("dct.vcd");
    $dumpvars(0,tb_dct);
end

  // Clock generation
  initial clk = 0;
  always #10 clk = ~clk;

  task pulse_enable_after_stall();
    wait(dut.stall == 1'b1);
    #50;
    i_enable = 1'b1;
    #20;
    i_enable = 1'b0;
endtask


  initial begin
    i_rst_n = 1'b0;
    i_enable = 1'b0;
    #10
    i_rst_n = 1'b1;
    i_enable = 1'b1;
    #10 
    i_enable = 1'b0;
    wait(dut.stall == 1'b1) 
     #50
     i_enable = 1'b1;
     #20
     i_enable = 1'b0;
    wait(dut.stall == 1'b1) 
     #50
     i_enable = 1'b1;
     #20
     i_enable = 1'b0;
    repeat(4093) begin
      pulse_enable_after_stall();
    end
  end

  // Load memory files
  initial begin
    $readmemh("stimulus_signed_hex_1.mem", input_mem);
    $readmemh("dct_output_hex.mem", golden_mem);
  end

  // Stimulus and checking
  initial begin
    errors = 0;
    cnt = 8;

      @(posedge clk);
    // First block: rows 0-7
      for (i = 0; i < 8; i++) begin
        @(posedge clk);
        if (dut.fifo_read == 1'b1) begin
          for (j = 0; j < 8; j++) begin
              i_data[j] = input_mem[i][j];
          end
        end else begin
          i--;  // Retry this row if fifo_read wasn't ready
      end
  end
 // 
 // // First block: rows 0-7
 //     for (i = 8 ; i < 16; i++) begin
 //       @(posedge clk);
 //       if (dut.fifo_read == 1'b1) begin
 //         for (j = 0; j < 8; j++) begin
 //             i_data[j] = input_mem[i][j];
 //         end
 //       end else begin
 //         i--;  // Retry this row if fifo_read wasn't ready
 //     end
 // end
 // 
 //     for (i = 16 ; i < 24; i++) begin
 //       @(posedge clk);
 //       if (dut.fifo_read == 1'b1) begin
 //         for (j = 0; j < 8; j++) begin
 //             i_data[j] = input_mem[i][j];
 //         end
 //       end else begin
 //         i--;  // Retry this row if fifo_read wasn't ready
 //     end
 // end


//  @(posedge clk);
//  for (i = 0; i < 36862; i++) begin
//    @(posedge clk);
//    if (dut.fifo_read == 1'b1) begin
//      for (j = 0; j < 8; j++) begin
//        i_data[j] = input_mem[i][j];
//     end
//      cnt++;
//    end else begin
//      i--;  // Retry this row if fifo_read wasn't ready
//  end
//end
//




  end

    


 
        

  // Wait pipeline delay (e.g. 5 cycles)
        /*
      @(posedge clk);

      // Wait one or more cycles for DUT latency (if pipeline)
      repeat (8) @(posedge clk);  // adjust this to your pipeline depth

      // Compare outputs
      for (j = 0; j < N; j++) begin
        if (o_data[j] !== golden_mem[i][j]) begin
          $display("❌ MISMATCH at vector %0d, output %0d: DUT=%0d, Expected=%0d",
                   i, j, o_data[j], golden_mem[i][j]);
          errors = errors + 1;
        end
      end
    end

    if (errors == 0)
      $display("✅ All tests passed!");
    else
      $display("❌ %0d mismatches found.", errors);
        */


/*
   initial begin
    errors = 0;
    cnt = 8;
    @(posedge clk) 
  
    for (i = 10; i < 18; i++) begin
  // Apply one row of inputs at posedge clk
      @(posedge clk);
      wait(dut.fifo_read == 1'b1)
       for (j = 0; j < 8; j++) begin
         i_data[j] = input_mem[i][j]; // blocking assignment ensures immediate value
       end

 
        

  // Wait pipeline delay (e.g. 5 cycles)
        /*
      @(posedge clk);

      // Wait one or more cycles for DUT latency (if pipeline)
      repeat (8) @(posedge clk);  // adjust this to your pipeline depth

      // Compare outputs
      for (j = 0; j < N; j++) begin
        if (o_data[j] !== golden_mem[i][j]) begin
          $display("❌ MISMATCH at vector %0d, output %0d: DUT=%0d, Expected=%0d",
                   i, j, o_data[j], golden_mem[i][j]);
          errors = errors + 1;
        end
      end
    end

    if (errors == 0)
      $display("✅ All tests passed!");
    else
      $display("❌ %0d mismatches found.", errors);
    end
  end
*/ 




initial begin
       #2000
       $finish;
end

endmodule
