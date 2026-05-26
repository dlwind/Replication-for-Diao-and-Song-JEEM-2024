set more off
graph drop _all
clear all

run "working_directory.do"


* --- 85th percentile date ---
clear
use main.dta

capture drop land_registry
capture drop year_start

gen year_start = region_startyear

drop if region_startyear == 0
gen land_registry = 0
replace land_registry = 1 if f_year >= year_start
replace land_registry = 0 if year_start ==1 & start_by_2020 <0.5

capture drop year_start_*
sort kallis_regionalunit_id f_year

forval v = 1(1)4 {
	gen year_start_lead`v' = 0
	bys kallis_regionalunit_id: replace year_start_lead`v'= 1 if f_year == year_start- `v'
}
forval v = 0(1)5 {
	gen year_start_post`v' = 0
	bys kallis_regionalunit_id: replace year_start_post`v'= 1 if f_year == year_start + `v'
}
gen year_start_all_lead = 0
bys kallis_regionalunit_id: replace year_start_all_lead= 1 if f_year <= year_start- 2

replace year_start_lead1 = 0

capture drop year_start_leadinfi
capture drop year_start_postinfi
gen year_start_leadinfi = 0
bys kallis_regionalunit_id: replace year_start_leadinfi= 1 if year_start- f_year >= 5


reghdfe ln_arable year_start_post* year_start_lead* rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id)
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo ax_85


* --- Max date ---
clear
use main.dta

capture drop land_registry
capture drop year_start

gen year_start = region_startyear_max

drop if region_startyear_max == 0
gen land_registry = 0
replace land_registry = 1 if f_year >= year_start
replace land_registry = 0 if year_start ==1 & start_by_2020 <0.5

capture drop year_start_*
sort kallis_regionalunit_id f_year

forval v = 1(1)4 {
	gen year_start_lead`v' = 0
	bys kallis_regionalunit_id: replace year_start_lead`v'= 1 if f_year == year_start- `v'
}
forval v = 0(1)5 {
	gen year_start_post`v' = 0
	bys kallis_regionalunit_id: replace year_start_post`v'= 1 if f_year == year_start + `v'
}

replace year_start_lead1 = 0

capture drop year_start_leadinfi
capture drop year_start_postinfi
gen year_start_leadinfi = 0
bys kallis_regionalunit_id: replace year_start_leadinfi= 1 if year_start- f_year >= 5



reghdfe ln_arable year_start_post* year_start_lead* rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id)
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo ax_max



* --- Earliest date ---
clear
use main.dta

capture drop land_registry
capture drop year_start

gen year_start = region_startyear_first

drop if region_startyear_first == 0
gen land_registry = 0
replace land_registry = 1 if f_year >= year_start
replace land_registry = 0 if year_start ==1 & start_by_2020 <0.5

capture drop year_start_*
sort kallis_regionalunit_id f_year

forval v = 1(1)4 {
	gen year_start_lead`v' = 0
	bys kallis_regionalunit_id: replace year_start_lead`v'= 1 if f_year == year_start- `v'
}
forval v = 0(1)5 {
	gen year_start_post`v' = 0
	bys kallis_regionalunit_id: replace year_start_post`v'= 1 if f_year == year_start + `v'
}

replace year_start_lead1 = 0

capture drop year_start_leadinfi
capture drop year_start_postinfi
gen year_start_leadinfi = 0
bys kallis_regionalunit_id: replace year_start_leadinfi= 1 if year_start- f_year >= 5

reghdfe ln_arable year_start_post* year_start_lead* rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id)
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo ax_first



* --- Median date ---
clear
use main.dta

capture drop land_registry
capture drop year_start

gen year_start = region_startyear_median

drop if region_startyear_median == 0
gen land_registry = 0
replace land_registry = 1 if f_year >= year_start
replace land_registry = 0 if year_start ==1 & start_by_2020 <0.5

capture drop year_start_*
sort kallis_regionalunit_id f_year

forval v = 1(1)4 {
	gen year_start_lead`v' = 0
	bys kallis_regionalunit_id: replace year_start_lead`v'= 1 if f_year == year_start- `v'
}
forval v = 0(1)5 {
	gen year_start_post`v' = 0
	bys kallis_regionalunit_id: replace year_start_post`v'= 1 if f_year == year_start + `v'
}

replace year_start_lead1 = 0

capture drop year_start_leadinfi
capture drop year_start_postinfi
gen year_start_leadinfi = 0
bys kallis_regionalunit_id: replace year_start_leadinfi= 1 if year_start- f_year >= 5



reghdfe ln_arable year_start_post* year_start_lead* rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id)
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo ax_median



* --- Latest date ---
clear
use main.dta

capture drop land_registry
capture drop year_start

gen year_start = region_startyear_last

drop if region_startyear_last == 0
gen land_registry = 0
replace land_registry = 1 if f_year >= year_start
replace land_registry = 0 if year_start ==1 & start_by_2020 <0.5

capture drop year_start_*
sort kallis_regionalunit_id f_year

forval v = 1(1)4 {
	gen year_start_lead`v' = 0
	bys kallis_regionalunit_id: replace year_start_lead`v'= 1 if f_year == year_start- `v'
}
forval v = 0(1)5 {
	gen year_start_post`v' = 0
	bys kallis_regionalunit_id: replace year_start_post`v'= 1 if f_year == year_start + `v'
}

replace year_start_lead1 = 0

capture drop year_start_leadinfi
capture drop year_start_postinfi
gen year_start_leadinfi = 0
bys kallis_regionalunit_id: replace year_start_leadinfi= 1 if year_start- f_year >= 5


reghdfe ln_arable year_start_post* year_start_lead* rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id)
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo ax_last



* --- 80th percentile date ---
clear
use main.dta

capture drop land_registry
capture drop year_start

gen year_start = region_startyear_80

drop if region_startyear_80 == 0
gen land_registry = 0
replace land_registry = 1 if f_year >= year_start
replace land_registry = 0 if year_start ==1 & start_by_2020 <0.5

capture drop year_start_*
sort kallis_regionalunit_id f_year

forval v = 1(1)4 {
	gen year_start_lead`v' = 0
	bys kallis_regionalunit_id: replace year_start_lead`v'= 1 if f_year == year_start- `v'
}
forval v = 0(1)5 {
	gen year_start_post`v' = 0
	bys kallis_regionalunit_id: replace year_start_post`v'= 1 if f_year == year_start + `v'
}

replace year_start_lead1 = 0

capture drop year_start_leadinfi
capture drop year_start_postinfi
gen year_start_leadinfi = 0
bys kallis_regionalunit_id: replace year_start_leadinfi= 1 if year_start- f_year >= 5

reghdfe ln_arable year_start_post* year_start_lead* rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id)
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo ax_80


* --- 90th percentile date ---
clear
use main.dta

capture drop land_registry
capture drop year_start

gen year_start = region_startyear_90

drop if region_startyear_90 == 0
gen land_registry = 0
replace land_registry = 1 if f_year >= year_start
replace land_registry = 0 if year_start ==1 & start_by_2020 <0.5

capture drop year_start_*
sort kallis_regionalunit_id f_year

forval v = 1(1)4 {
	gen year_start_lead`v' = 0
	bys kallis_regionalunit_id: replace year_start_lead`v'= 1 if f_year == year_start- `v'
}
forval v = 0(1)5 {
	gen year_start_post`v' = 0
	bys kallis_regionalunit_id: replace year_start_post`v'= 1 if f_year == year_start + `v'
}

replace year_start_lead1 = 0

capture drop year_start_leadinfi
capture drop year_start_postinfi
gen year_start_leadinfi = 0
bys kallis_regionalunit_id: replace year_start_leadinfi= 1 if year_start- f_year >= 5


reghdfe ln_arable year_start_post* year_start_lead* rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id)
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo ax_90




* --- 70th percentile date ---
clear
use main.dta

capture drop land_registry
capture drop year_start

gen year_start = region_startyear_70

drop if region_startyear_70 == 0
gen land_registry = 0
replace land_registry = 1 if f_year >= year_start
replace land_registry = 0 if year_start ==1 & start_by_2020 <0.5

capture drop year_start_*
sort kallis_regionalunit_id f_year

forval v = 1(1)4 {
	gen year_start_lead`v' = 0
	bys kallis_regionalunit_id: replace year_start_lead`v'= 1 if f_year == year_start- `v'
}
forval v = 0(1)5 {
	gen year_start_post`v' = 0
	bys kallis_regionalunit_id: replace year_start_post`v'= 1 if f_year == year_start + `v'
}

replace year_start_lead1 = 0

capture drop year_start_leadinfi
capture drop year_start_postinfi
gen year_start_leadinfi = 0
bys kallis_regionalunit_id: replace year_start_leadinfi= 1 if year_start- f_year >= 5


reghdfe ln_arable year_start_post* year_start_lead* rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id)
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo ax_70



* --- 60th percentile date ---
clear
use main.dta

capture drop land_registry
capture drop year_start

gen year_start = region_startyear_60

drop if region_startyear_60 == 0
gen land_registry = 0
replace land_registry = 1 if f_year >= year_start
replace land_registry = 0 if year_start ==1 & start_by_2020 <0.5

capture drop year_start_*
sort kallis_regionalunit_id f_year

forval v = 1(1)4 {
	gen year_start_lead`v' = 0
	bys kallis_regionalunit_id: replace year_start_lead`v'= 1 if f_year == year_start- `v'
}
forval v = 0(1)5 {
	gen year_start_post`v' = 0
	bys kallis_regionalunit_id: replace year_start_post`v'= 1 if f_year == year_start + `v'
}

replace year_start_lead1 = 0

capture drop year_start_leadinfi
capture drop year_start_postinfi
gen year_start_leadinfi = 0
bys kallis_regionalunit_id: replace year_start_leadinfi= 1 if year_start- f_year >= 5

reghdfe ln_arable year_start_post* year_start_lead* rr tmean if f_year>2010 & f_year <2020, absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id)
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo ax_60




esttab ax_first ax_median ax_last ax_90 ax_80 ax_70 ax_60, star(* 0.10 ** 0.05 *** 0.01) cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))

#delimit ;
esttab ax_first ax_median ax_last ax_90 ax_80 ax_70 ax_60 using "table/TA6.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(year_start_post*)
coeflabels(year_start_post0 "same year effect" year_start_post1 "1st year effect"
year_start_post2 "2nd year effect" year_start_post3 "3rd year effect"
year_start_post4 "4th year effect" year_start_post5 "5th year effect")
s(avg_dep weather year regionalunit obs,
label("Mean of Dep. Var." "Weather Control" "Year FE" "Regional Unit FE" "Observations"))
mgroups("Log, # of Agri. Fire Events", pattern(1 0 0 0 0 0 0))
mlabels("Earliest" "Median" "Latest" "90" "80" "70" "60")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr
