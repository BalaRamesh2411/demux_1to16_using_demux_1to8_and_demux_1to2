vlib work
vlog demux_1to16_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all
