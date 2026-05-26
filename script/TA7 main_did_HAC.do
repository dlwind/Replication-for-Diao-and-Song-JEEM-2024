set more off
graph drop _all
clear all

run "working_directory.do"

use main.dta
drop if region_startyear == 0

drop if f_year > 2019 | f_year < 2011
gen id = _n

acreg ln_arable year_start_lead* year_start_post* rr tmean, pfe2(kallis_regionalunit_id) pfe1(f_year) ///
spatial latitude(ycoord) longitude(xcoord) dist(50) id(id) time(f_year) lag(1000) hac bartlett
sum arable
estadd local avg_dep `=round(r(mean),0.001)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a1

acreg ln_arable year_start_lead* year_start_post* rr tmean, pfe2(kallis_regionalunit_id) pfe1(f_year) ///
spatial latitude(ycoord) longitude(xcoord) dist(100) id(id) time(f_year) lag(1000) hac bartlett
sum arable
estadd local avg_dep `=round(r(mean),0.001)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a2

acreg ln_arable year_start_lead* year_start_post* rr tmean, pfe2(kallis_regionalunit_id) pfe1(f_year) ///
spatial latitude(ycoord) longitude(xcoord) dist(500) id(id) time(f_year) lag(1000) hac bartlett
sum arable
estadd local avg_dep `=round(r(mean),0.001)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a3

acreg lnburned_crop year_start_lead* year_start_post* rr tmean, pfe2(kallis_regionalunit_id) pfe1(f_year) ///
spatial latitude(ycoord) longitude(xcoord) dist(50) id(id) time(f_year) lag(1000) hac bartlett
sum burned_crop if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.001)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo b1

acreg lnburned_crop year_start_lead* year_start_post* rr tmean, pfe2(kallis_regionalunit_id) pfe1(f_year) ///
spatial latitude(ycoord) longitude(xcoord) dist(100) id(id) time(f_year) lag(1000) hac bartlett
sum burned_crop if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.001)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo b2

acreg lnburned_crop year_start_lead* year_start_post* rr tmean, pfe2(kallis_regionalunit_id) pfe1(f_year) ///
spatial latitude(ycoord) longitude(xcoord) dist(500) id(id) time(f_year) lag(1000) hac bartlett
sum burned_crop if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.001)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo b3


esttab a1 a2 a3 b1 b2 b3, cells(b(star fmt(%09.3g)) se(par fmt(%09.3g))) star(* 0.10 ** 0.05 *** 0.01)

#delimit ;
esttab a1 a2 a3 b1 b2 b3 using "table/TA7.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(year_start_post0 year_start_post1 year_start_post2 year_start_post3 year_start_post4 year_start_post5)
coeflabels(year_start_post0 "same year effect" year_start_post1 "1st year effect"
year_start_post2 "2nd year effect" year_start_post3 "3rd year effect"
year_start_post4 "4th year effect" year_start_post5 "5th year effect")
s(avg_dep weather year regionalunit obs,
label("Mean of Dep. Var." "Weather Control" "Year FE" "Regional Unit FE" "Observations"))
mgroups("# of Agri. Fire Events" "Agri. Burned Area", pattern(1 0 0 1 0 0))
mlabels("50km" "100km" "500km" "50km" "100km" "500km")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr
