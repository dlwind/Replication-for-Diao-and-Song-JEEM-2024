set more off
graph drop _all
clear all

run "working_directory.do"

use main.dta
drop if region_startyear == 0

gen percent_arable = arable /region_area *1000000
gen percent_burned_crop = burned_crop /region_area *1000000
gen percent_burnclc_arable = burnclc_arable /region_area *1000000

gen crop_area_percent = Totalcultivatedagriculturalan /region_area*1000000

xtile x=Cropsonarableland   if f_year ==2013, n(10)
egen agri_group = max(x), by (kallis_regionalunit_id)
drop x


foreach v of varlist total arable  arable100 arable95 arable20 arable80 arable50 urban forest burned_all burned_crop burned_tree burnclc_arable  {
	gen arc`v' = asinh(`v')
	}

reghdfe arcarable  rr tmean year_start_lead*  year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a1

reghdfe percent_arable  rr tmean year_start_lead*  year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum percent_arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.001)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a2


reghdfe arcburnclc_arable rr tmean  year_start_lead*  year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum burnclc_arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo b1

reghdfe percent_burnclc_arable rr tmean  year_start_lead*  year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum percent_burned_crop if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.001)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo b2


esttab a1 a2 b1 b2 , cells(b(star fmt(%09.3g)) se(par fmt(%09.3g))) star(* 0.10 ** 0.05 *** 0.01)

#delimit ;
esttab a1 a2 b1 b2 using "table/TA5.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(year_start_post0 year_start_post1 year_start_post2 year_start_post3 year_start_post4 year_start_post5)
coeflabels(year_start_post0 "same year effect" year_start_post1 "1st year effect"
year_start_post2 "2nd year effect" year_start_post3 "3rd year effect"
year_start_post4 "4th year effect" year_start_post5 "5th year effect")
s(avg_dep weather year regionalunit obs,
label("Mean of Dep. Var." "Weather Control" "Year FE" "Regional Unit FE" "Observations"))
mgroups("# of Agri. Fire Events" "Agri. Burned Area", pattern(1 0 1 0))
mlabels("Arcsinh" "Normalize" "Arcsinh" "Normalize")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr
