set more off
graph drop _all
clear all


run "working_directory.do"


use main.dta
drop if region_startyear == 0

reghdfe ln_nearurban1  land_registry rr tmean  if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum nearurban1  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo b1


reghdfe ln_nearurban2   land_registry rr tmean  if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum nearurban2  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo b2


reghdfe ln_nearurban99   land_registry rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum nearurban99  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo b5

esttab b1 b2  b5 ,star(* 0.10 ** 0.05 *** 0.01)  se


reghdfe ln_nearforest1  land_registry rr tmean  if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum nearforest1  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo c1


reghdfe ln_nearforest2   land_registry rr tmean  if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum nearforest2  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo c2


reghdfe ln_nearforest99   land_registry rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum nearforest99  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo c5

esttab c1 c2 c5 b1 b2 b5 ,star(* 0.10 ** 0.05 *** 0.01)  se


#delimit ;
esttab c1 c2 c5 b1 b2 b5 using "table/T3.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(land_registry)
coeflabels(land_registry "Land Registry")
s(avg_dep year regionalunit weather obs,
label("Mean of Dep. Var." "Year FE" "Regional Unit FE" "Weather Control" "Observations"))
mgroups("Log, # of Forest Fires" "Log, # of Urban Fires", pattern(1 0 0 1 0 0))
mlabels("<1km" "1-3km" ">3km" "<1km" "1-3km" ">3km")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr
