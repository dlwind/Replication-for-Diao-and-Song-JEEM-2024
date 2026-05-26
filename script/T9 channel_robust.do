set more off
graph drop _all
clear all


run "working_directory.do"


use main.dta
drop if region_startyear == 0

reghdfe lnagri_high   land_registry rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum agri_high if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo c1


reghdfe lnagri_low  land_registry rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum agri_low if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo c3


reghdfe lndaytime   land_registry rr tmean if f_year>2010 & f_year <2020 , absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum daytime if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo c4

reghdfe lnnighttime   land_registry rr tmean if f_year>2010 & f_year <2020 , absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum nighttime if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo c5


esttab c1 c3 c4 c5 ,star(* 0.10 ** 0.05 *** 0.01)  se

#delimit ;
esttab c1 c3 c4 c5 using "table/T9.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(land_registry)
coeflabels(land_registry "Land Registry")
s(avg_dep year regionalunit weather obs,
label("Mean of Dep. Var." "Year FE" "Regional Unit FE" "Weather Control" "Observations"))
mlabels("Agri. High" "Agri. Low" "Daytime" "Nighttime")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr
