set more off
graph drop _all
clear all

run "working_directory.do"

use main.dta
drop if region_startyear == 0
drop arable0 arable100 arable20 arable40 arable50 arable60 arable70 arable80 arable90 arable_unweighted


replace year_start =9999 if year_start ==1 & start_by_2020 <=0.5

forvalues i =2006(1)2020 {
gen lnarable__`i' = lnarable if f_year == `i'
egen lnarable_`i' = max(lnarable__`i'), by(kallis_regionalunit_id)
drop lnarable__`i'
}

forvalues i =2006(1)2020 {
gen lnburnclc_arable__`i' = lnburnclc_arable if f_year == `i'
egen lnburnclc_arable_`i' = max(lnburnclc_arable__`i'), by(kallis_regionalunit_id)
drop lnburnclc_arable__`i'
}

forvalues i =2014(1)2019 {
gen land_dummy_`i' = (year_start==`i')
}
gen land_dummy_2020 = (year_start<2020)


forvalues i =2014(1)2019 {
local x = `i'-1
gen diff_arable_`i' = lnarable_`i'-lnarable_`x'
}

gen lnarable_lag1 = arable[_n-1]
gen diff_arable = lnarable - lnarable_lag1

gen diff_arable_2014_2011 = lnarable_2014-lnarable_2012
gen diff_arable_2017_2011 = lnarable_2017-lnarable_2012
gen diff_arable_2017_2014 = lnarable_2017-lnarable_2014
gen diff_arable_2019_2014 = lnarable_2019-lnarable_2014


reg diff_arable_2014_2011  year_start if year_start >=2014 & f_year ==2014
test year_start
estadd local p_value `=round(r(p),0.01)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
sum diff_arable_2014_2011 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
eststo a1


reg diff_arable_2017_2011  year_start if year_start>=2017 & f_year ==2017
test year_start
estadd local p_value `=round(r(p),0.01)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
sum diff_arable_2017_2011 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
eststo a2

reg diff_arable_2017_2014  year_start if year_start>=2017 & f_year ==2017
test year_start
estadd local p_value `=round(r(p),0.01)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
sum diff_arable_2017_2014 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
eststo a3

reg diff_arable_2019_2014  land_dummy_2020 if year_start>=2019 & f_year ==2014
test land_dummy_2020
estadd local p_value `=round(r(p),0.01)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
sum diff_arable_2019_2014 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
eststo a4

reg diff_arable_2014_2011  land_dummy_2020 if year_start>=2014 & f_year ==2014
test land_dummy_2020
estadd local p_value `=round(r(p),0.01)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
sum diff_arable_2014_2011 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
eststo a5


esttab a1 a2 a3 a4 a5 , star(* 0.10 ** 0.05 *** 0.01) cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))

#delimit ;
esttab a1 a2 a3 a4 a5 using "table/TA2.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(year_start land_dummy_2020)
coeflabels(year_start "Year of Land Registry"
land_dummy_2020 "Land Registry by 2019 (0/1)"
euro_DEMO_R_D3DENS "Population Density"
total_machine "# of Agri. Machinery"
Cropsonarableland "Crop Area")
s(avg_dep p_value r_square obs,
label("Mean Dep. Var." "P-value of F-test" "Adj. R-squared" "Observations"))
mgroups("# of Agri. Fire Events, Log", pattern(1 0 0 0 0))
mlabels("14-11" "17-11" "17-14" "19-14" "14-11")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr



gen diff_burn_2014_2011 = lnburnclc_arable_2014-lnburnclc_arable_2011
gen diff_burn_2017_2011 = lnburnclc_arable_2017-lnburnclc_arable_2011
gen diff_burn_2017_2014 = lnburnclc_arable_2017-lnburnclc_arable_2014
gen diff_burn_2019_2014 = lnburnclc_arable_2019-lnburnclc_arable_2014


reg diff_burn_2014_2011  year_start if year_start >=2014 & f_year ==2014
test year_start
estadd local p_value `=round(r(p),0.01)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
sum diff_burn_2014_2011 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
eststo b1


reg diff_burn_2017_2011  year_start if year_start>=2017 & f_year ==2017
test year_start
estadd local p_value `=round(r(p),0.01)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
sum diff_burn_2017_2011 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
eststo b2

reg diff_burn_2017_2014  year_start if year_start>=2017 & f_year ==2017
test year_start
estadd local p_value `=round(r(p),0.01)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
sum diff_burn_2017_2014 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
eststo b3

reg diff_burn_2019_2014  land_dummy_2020 if year_start>=2019 & f_year ==2014
test land_dummy_2020
estadd local p_value `=round(r(p),0.01)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
sum diff_burn_2019_2014 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
eststo b4

reg diff_burn_2014_2011  land_dummy_2020 if year_start>=2014 & f_year ==2014
test land_dummy_2020
estadd local p_value `=round(r(p),0.01)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
sum diff_burn_2014_2011 if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
eststo b5


esttab b1 b2 b3 b4 b5 , star(* 0.10 ** 0.05 *** 0.01) cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))

#delimit ;
esttab b1 b2 b3 b4 b5 using "table/TA3.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(year_start land_dummy_2020)
coeflabels(year_start "Year of Land Registry"
land_dummy_2020 "Land Registry by 2019 (0/1)"
euro_DEMO_R_D3DENS "Population Density"
total_machine "# of Agri. Machinery"
Cropsonarableland "Crop Area")
s(avg_dep p_value r_square obs,
label("Mean Dep. Var." "P-value of F-test" "Adj. R-squared" "Observations"))
mgroups("Agri. Burned Areas, Log", pattern(1 0 0 0 0))
mlabels("14-11" "17-11" "17-14" "19-14" "14-11")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr
