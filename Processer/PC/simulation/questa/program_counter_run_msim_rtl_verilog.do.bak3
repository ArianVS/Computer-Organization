transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Procesador/PC {C:/Users/arian/OneDrive/Documentos/Procesador/PC/program_counter.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Procesador/PC {C:/Users/arian/OneDrive/Documentos/Procesador/PC/adder.sv}

vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Procesador/PC {C:/Users/arian/OneDrive/Documentos/Procesador/PC/pc_tb.sv}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  pc_tb

add wave *
view structure
view signals
run 200 ns
