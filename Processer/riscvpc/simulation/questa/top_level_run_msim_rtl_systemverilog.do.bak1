transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/top_level.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/vgaClock/synthesis/submodules {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/vgaClock/synthesis/submodules/vgaClock_video_pll_0_video_pll.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/vgaClock/synthesis/submodules {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/vgaClock/synthesis/submodules/vgaClock_video_pll_0.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/vgaClock/synthesis/submodules {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/vgaClock/synthesis/submodules/altera_up_avalon_reset_from_locked_signal.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/vgaClock/synthesis {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/vgaClock/synthesis/vgaClock.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/hexa.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/program_counter.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/adder.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/arithmetic_logic_unit.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/register_unit.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/control_unit.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/multiplexer.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/immediate_generator.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/multiplexer_3in.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/branch_unit.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/color.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/instruction_memory.sv}
vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/data_memory.sv}

vlog -sv -work work +incdir+C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc {C:/Users/arian/OneDrive/Documentos/Arqui/Processer/riscvpc/top_level_tb.sv}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  top_level_tb

add wave *
view structure
view signals
run -all
