set more off
graph drop _all
clear all

run "working_directory.do"

use main.dta
drop if region_startyear == 0

sum Station2010_far Station2010_near Station2019_far Station2019_near if f_year>2010 & f_year <2020

reghdfe lnStation2010_far    land_registry rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Station2010_far  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo a1


reghdfe lnStation2010_near   land_registry rr tmean  if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Station2010_near  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo a2

reghdfe lnStation2019_far    land_registry rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Station2019_far  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo a3


reghdfe lnStation2019_near   land_registry rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Station2019_near  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local regionalunit "X"
estadd local year "X"
estadd local weather "X"
estadd local obs `e(N)'
eststo a4

esttab a1 a2 a3 a4 ,star(* 0.10 ** 0.05 *** 0.01)  se

#delimit ;
esttab a1 a2 a3 a4 using "table/TA9.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(land_registry)
coeflabels(land_registry "Land Registry")
s(avg_dep year regionalunit weather obs,
label("Mean of Dep. Var." "Year FE" "Regional Unit FE" "Weather Control" "Observations"))
mgroups("Fire Stations in 2010" "Fire Stations in 2019", pattern(1 0 1 0))
mlabels("Remote Fire" "Nearby Fire" "Remote Fire" "Nearby Fire")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr

gen treated_group = 2 if year_start <2017 & year_start !=1
replace treated_group = 8 if year_start >=2017
replace treated_group = 14 if year_start ==1



tempname myresults4
postfile `myresults4' group high high_upperbound high_lowerbound low low_upperbound low_lowerbound using myresults4.dta ,replace
forval i =2(6)16 {

	sum firestation_number2010 if treated_group== `i'
	global high `=r(mean)'
	global high_upperbound (`=r(mean)+r(sd)')
	global high_lowerbound  (`=r(mean)-r(sd)')

	post `myresults4' (`i') ($high) ($high_upperbound) ($high_lowerbound) (.) (.) (.)

	sum firestation_number2019 if treated_group== `i'
	global low `=r(mean)'
	global low_upperbound (`=r(mean)+r(sd)')
	global low_lowerbound  (`=r(mean)-r(sd)')

	post `myresults4' (`i'+2) (.) (.) (.) ($low) ($low_upperbound) ($low_lowerbound)
}


* graph code adapted from https://stats.oarc.ucla.edu/stata/code/graphing-means-and-confidence-intervals-by-multiple-group-variables/
postclose `myresults4'
use myresults4, clear
sort group
rename group x
label variable high "# of Fire Station in 2010"


label  define x      2 " "   3 "Early Treated"  4 " "  ///
                     8 " "   9  "Late Treated"  10 " "  ///
					 14 " " 15 "Not Treated" 16 " "

label  value x x

#delimit ;
twoway
( rcap high_upperbound  high_lowerbound x , lcolor(black) )
(scatter high x , msymbol(square) msize(large))
( rcap low_upperbound  low_lowerbound x , lcolor(black) )
(scatter low x , msymbol(triangle) msize(large)),
ytitle("Average # of Fire Stations")
graphregion(color(white)) bgcolor(white)
xtitle("") xlabel(2(1)4 8(1)10 14(1)16 ,valuelabel) xlabel(,tlength(0)) xscale(range(0 18) titlegap(1))
legend( order(2 4 1) label(2 "2010") label(4 "2019") label (1 "One Standard deviation")  pos(6) col(2)	) ;
#delimit cr


graph export "figure/FA4.png", replace
