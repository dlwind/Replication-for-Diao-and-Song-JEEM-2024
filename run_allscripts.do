set more off
graph drop _all
clear all

run "working_directory.do"

* Tables
do "script/T1 summary.do"
do "script/T2 TA1 main_did.do"
do "script/T3 main spillover.do"
do "script/T4 cross_section_balance_test.do"
do "script/T5 main_smoke_did.do"
do "script/T6 channel_area.do"
do "script/T7 T8 channel_equip.do"
do "script/T9 channel_robust.do"
do "script/TA2 TA3 cross_section_diff.do"
do "script/TA4 main_did_control.do"
do "script/TA5 main_did_robust.do"
do "script/TA6 main_did_varyingdate.do"
do "script/TA7 main_did_HAC.do"
do "script/TA8 FA1 CAP.do"
do "script/TA9 FA4 channel_firestation.do"

* Figures
do "script/F3 main_did_graph.do"
do "script/F4 TB11 smoke_graph.do"
do "script/F5 F6 channel_stubble.do"
do "script/FA2 FA3 city_graph.do"
do "script/FA5 farm_structural_analysis.do"
do "script/TB12 weather_station collapse.do"
do "script/TB13 channel_area_graph.do"
do "script/TB14 channel_equip_graph_revise.do"
