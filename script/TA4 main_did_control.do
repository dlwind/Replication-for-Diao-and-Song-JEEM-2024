set more off
graph drop _all
clear all

run "working_directory.do"

use main.dta
drop if region_startyear == 0

gen region_id = (kallis_regionalunit_id- mod(kallis_regionalunit_id,100))/100
gen total_machine = irrigation_system +sprayer +tractor+ sowing_machine +combine +other_machine

gen pre_trend = 0
replace pre_trend = f_year - year_start  +1 if f_year < year_start
replace pre_trend = 0 if year_start == 1

gen TimeXXCropsonarableland = Cropsonarableland * pre_trend
gen TimeXXtotal_machine = total_machine * pre_trend
gen TimeXXeuro_DEMO_R_D3DENS = euro_DEMO_R_D3DENS * pre_trend

gen percent_arable = arable /region_area *1000000
gen percent_burned_crop = burned_crop /region_area *1000000

gen crop_area_percent = Totalcultivatedagriculturalan  /region_area*1000000

xtile x=  Cropsonarableland   if f_year ==2013, n(10)
egen agri_group = max(x), by (kallis_regionalunit_id)
drop x


reghdfe ln_arable  rr tmean year_start_lead*  year_start_post*  if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a1

reghdfe ln_arable  rr tmean year_start_lead*  year_start_post* total_machine    euro_DEMO_R_D3DENS   Cropsonarableland   if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local additional "X"
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a2


reghdfe lnburnclc_arable rr tmean  year_start_lead*  year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum burnclc_arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo b1


reghdfe lnburnclc_arable rr tmean  year_start_lead*  year_start_post* total_machine  euro_DEMO_R_D3DENS     Cropsonarableland    if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum burnclc_arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local additional "X"
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo b2


esttab a1 a2 b1 b2 , star(* 0.10 ** 0.05 *** 0.01) cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))

#delimit ;
esttab a1 a2 b1 b2 using "table/TA4.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(euro_DEMO_R_D3DENS total_machine Cropsonarableland
year_start_post0 year_start_post1 year_start_post2 year_start_post3 year_start_post4 year_start_post5)
coeflabels(year_start_post0 "same year effect" year_start_post1 "1st year effect"
year_start_post2 "2nd year effect" year_start_post3 "3rd year effect"
year_start_post4 "4th year effect" year_start_post5 "5th year effect"
euro_DEMO_R_D3DENS "Population Density"
total_machine "# of Agri. Machinery"
Cropsonarableland "Crop Area")
s(avg_dep weather additional year regionalunit obs,
label("Mean of Dep. Var." "Weather Control" "Additional Controls" "Year FE" "Regional Unit FE" "Observations"))
mgroups("Log, # of Fire Events" "Log, Burned Area", pattern(1 0 1 0))
mlabels(none)
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr
