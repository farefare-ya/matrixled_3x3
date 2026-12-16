transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+/home/arch32/apsisdig/src {/home/arch32/apsisdig/src/matrix3x3_latch_core.sv}
vlog -sv -work work +incdir+/home/arch32/apsisdig/fpga {/home/arch32/apsisdig/fpga/btn_debounce_pulse.sv}
vlog -sv -work work +incdir+/home/arch32/apsisdig/fpga {/home/arch32/apsisdig/fpga/matrix3x3_fpga_top.sv}

vlog -sv -work work +incdir+/home/arch32/apsisdig/fpga/../tb {/home/arch32/apsisdig/fpga/../tb/tb_matrix3x3_fpga_top.sv}
vlog -sv -work work +incdir+/home/arch32/apsisdig/fpga {/home/arch32/apsisdig/fpga/matrix3x3_fpga_top.sv}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  cumicumi

add wave *
view structure
view signals
run -all
