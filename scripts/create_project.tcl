# Recreate the Vivado project for the supercomputer CPU.
#
# Usage:
#   vivado -mode batch -source scripts/create_project.tcl
#
# The project is generated under build/ so the repository itself only
# contains sources, constraints, and simulation files.

set script_dir [file normalize [file dirname [info script]]]
set repo_dir   [file normalize [file join $script_dir ..]]
set build_dir  [file join $repo_dir build]
set src_root   [file join $repo_dir supercomputer.srcs]

set proj_name "supercomputer"
set part      "xc7a35tcpg236-1"

file mkdir $build_dir

create_project $proj_name $build_dir -part $part -force

add_files [glob -nocomplain [file join $src_root sources_1 new *.v]]
add_files -fileset sim_1 [glob -nocomplain [file join $src_root sim_1 new *.v]]
add_files -fileset sim_1 [file join $repo_dir tb_cpu_behav.wcfg]
add_files -fileset constrs_1 [file join $src_root constrs_1 imports cmoda7btn_demo CmodA7_B.xdc]

set_property top cpu [get_filesets sources_1]
set_property top tb_cpu [get_filesets sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

puts "Created [file join $build_dir $proj_name.xpr]"
