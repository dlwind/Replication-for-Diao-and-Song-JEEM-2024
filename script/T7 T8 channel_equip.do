set more off
graph drop _all
clear all

run "working_directory.do"

use main.dta
drop if region_startyear == 0

reghdfe lnsprayer  land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum sprayer if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c1


reghdfe lntractor   land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum tractor if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c2


reghdfe lncombine   land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum combine if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c3


reghdfe lnsowing_machine   land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum sowing_machine if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c4


reghdfe lnirrigation_system   land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum irrigation_system if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c5


reghdfe lnother_machine   land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum other_machine if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c6


esttab c1 c2 c3 c4 c5 c6 ,star(* 0.10 ** 0.05 *** 0.01)  se

#delimit ;
esttab c1 c2 c3 c4 c5 c6 using "table/T7.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(land_registry)
coeflabels(land_registry "Land Registry")
s(avg_dep year regionalunit obs,
label("Mean of Dep. Var." "Year FE" "Regional Unit FE" "Observations"))
mlabels("Sprayer" "Tractor" "Combine" "Sowing" "Irrigation" "Other Machinery")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr


reghdfe lnPowersprayersofhighpressure1    land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Powersprayersofhighpressure1 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c6

reghdfe lnPowerdusters1    land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Powerdusters1 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c7


reghdfe lnPowersprayerslinearcultivator1    land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Powersprayerslinearcultivator1 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c8


reghdfe lnPowersprayersportable1    land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Powersprayersportable1 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c9


reghdfe lnSelfpropelledgunsprinklingun1    land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Selfpropelledgunsprinklingun1 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c10


reghdfe lnDropirrigationsystems1    land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Dropirrigationsystems1 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c11


esttab c6 c7 c8 c9 c10 c11 ,star(* 0.10 ** 0.05 *** 0.01)  se

#delimit ;
esttab c6 c7 c8 c9 c10 c11 using "table/T8.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(land_registry)
coeflabels(land_registry "Land Registry")
s(avg_dep year regionalunit obs,
label("Mean of Dep. Var." "Year FE" "Regional Unit FE" "Observations"))
mlabels("Pressure Sprayer" "Duster Sprayer" "Linear Sprayer" "Portable Sprayer" "Self-propelled Sprinkler" "Drop Irrigation")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr
