onerror {quit -f}
vlib work
vlog -work work example_schematic.vo
vlog -work work example_schematic.vt
vsim -novopt -c -t 1ps -L cycloneii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.example_schematic_vlg_vec_tst
vcd file -direction example_schematic.msim.vcd
vcd add -internal example_schematic_vlg_vec_tst/*
vcd add -internal example_schematic_vlg_vec_tst/i1/*
add wave /*
run -all
