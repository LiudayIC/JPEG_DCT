onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned /tb_dct/i
add wave -noupdate /tb_dct/j
add wave -noupdate /tb_dct/dut/i_clk
add wave -noupdate /tb_dct/dut/i_rst_n
add wave -noupdate /tb_dct/dut/i_data_x0
add wave -noupdate /tb_dct/dut/i_data_x1
add wave -noupdate /tb_dct/dut/i_data_x2
add wave -noupdate /tb_dct/dut/i_data_x3
add wave -noupdate /tb_dct/dut/i_data_x4
add wave -noupdate /tb_dct/dut/i_data_x5
add wave -noupdate /tb_dct/dut/i_data_x6
add wave -noupdate /tb_dct/dut/i_data_x7
add wave -noupdate /tb_dct/dut/i_enable
add wave -noupdate /tb_dct/dut/i_column0
add wave -noupdate /tb_dct/dut/i_column1
add wave -noupdate /tb_dct/dut/i_column2
add wave -noupdate /tb_dct/dut/i_column3
add wave -noupdate /tb_dct/dut/i_column4
add wave -noupdate /tb_dct/dut/i_column5
add wave -noupdate /tb_dct/dut/i_column6
add wave -noupdate /tb_dct/dut/i_column7
add wave -noupdate /tb_dct/dut/o_dct_rdy
add wave -noupdate /tb_dct/dut/column_enable
add wave -noupdate /tb_dct/dut/o_column_cnt
add wave -noupdate /tb_dct/dut/row_dct_x0
add wave -noupdate /tb_dct/dut/row_dct_x1
add wave -noupdate /tb_dct/dut/row_dct_x2
add wave -noupdate /tb_dct/dut/row_dct_x3
add wave -noupdate /tb_dct/dut/row_dct_x4
add wave -noupdate /tb_dct/dut/row_dct_x5
add wave -noupdate /tb_dct/dut/row_dct_x6
add wave -noupdate /tb_dct/dut/row_dct_x7
add wave -noupdate /tb_dct/dut/dct_1d_cnt
add wave -noupdate /tb_dct/dut/column_cnt
add wave -noupdate /tb_dct/dut/pixel_in_cnt
add wave -noupdate /tb_dct/dut/stall
add wave -noupdate /tb_dct/dut/we
add wave -noupdate /tb_dct/dut/tf_complete
add wave -noupdate /tb_dct/dut/fifo_read
add wave -noupdate /tb_dct/dut/enable
add wave -noupdate /tb_dct/dut/main_cnt
add wave -noupdate /tb_dct/dut/nxt_blk
add wave -noupdate /tb_dct/dut/o_busy
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {832 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {3426 ns}
