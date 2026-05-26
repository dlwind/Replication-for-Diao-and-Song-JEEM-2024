set more off
graph drop _all
clear all


run "working_directory.do"
use main.dta
drop if region_startyear == 0

rename Totalcultivatedagriculturalan  Totalcultivated
rename Areasundertreescompactplant TreeArea
rename Powersprayersofhighpressure1 Pressurespray


rename arable arable_temp
rename burnclc_arable  burnclc_arable_temp
rename badday_arable_percent badday_arable_percent_temp
rename agri_high agri_high_temp
rename agri_low agri_low_temp
rename daytime daytime_temp
rename nighttime nighttime_temp
rename Station2010_far Station2010_far_temp
rename Station2010_near Station2010_near_temp
rename Totalcultivated Totalcultivated_temp
rename Cropsonarableland Cropsonarableland_temp
rename TreeArea TreeArea_temp
rename Fallowland Fallowland_temp
rename sprayer sprayer_temp
rename Pressurespray Pressurespray_temp
rename Gardenarea1 Garden_temp
rename Vinesgrapesandraisins Vine_temp
rename euro_DEMO_R_D3DENS popdensity_temp

#delimit ;
global summary_variable
"arable_temp  burnclc_arable_temp badday_arable_percent_temp
agri_high_temp  agri_low_temp daytime nighttime_temp  Station2010_far_temp  Station2010_near_temp
Totalcultivated_temp Cropsonarableland_temp TreeArea_temp Fallowland_temp
sprayer_temp Pressurespray_temp Garden_temp Vine_temp popdensity_temp";
#delimit cr

drop if f_year >2019
drop if f_year <2011
replace year_start =9999 if year_start ==1 & start_by_2020 <=0.5
replace year_start =9999 if year_start ==1 & start_by_2020 >0.5


eststo treat_early_before: estpost sum    $summary_variable     if year_start <2017 & f_year<2014
eststo treat_early_after: estpost sum    $summary_variable     if year_start <2017 & f_year>=2014

eststo treat_late_before: estpost sum    $summary_variable   if year_start >=2017 & f_year<2014
eststo treat_late_after: estpost sum    $summary_variable   if year_start >=2017 & f_year>=2014




rename *_temp *

#delimit ;
global summary_variable_temp1
"arable  burnclc_arable badday_arable_percent
agri_high  agri_low daytime nighttime  Station2010_far  Station2010_near
Totalcultivated Cropsonarableland TreeArea Fallowland
sprayer Pressurespray Garden Vine popdensity";
#delimit cr

foreach v of varlist $summary_variable_temp1     {
	egen x = mean(`v') if year_start <2017 & f_year<2014
	egen `v'_beforeE = mean(x)
	drop x
	egen x = mean(`v') if year_start <2017 & f_year>=2014 & f_year <2019
	egen `v'_afterE =  mean(x)
	drop x
	gen `v'_temp = 0
	replace `v'_temp = (`v'_afterE-`v'_beforeE)/`v'_beforeE if `v'_beforeE!=0
	replace `v'_temp = 1 if `v'_beforeE==0 & `v'_afterE !=0
	}
#delimit ;
global ratio_variableE
"arable_temp  burnclc_arable_temp badday_arable_percent_temp
agri_high_temp  agri_low_temp daytime_temp nighttime_temp  Station2010_far_temp  Station2010_near_temp
Totalcultivated_temp Cropsonarableland_temp TreeArea_temp Fallowland_temp
sprayer_temp Pressurespray_temp Garden_temp Vine_temp popdensity_temp ";
#delimit cr



eststo treat_early: estpost sum    $ratio_variableE     if year_start <2017  & f_year==2014

drop *_temp

#delimit ;
global summary_variable_temp2
"arable  burnclc_arable badday_arable_percent
agri_high  agri_low daytime nighttime  Station2010_far  Station2010_near
Totalcultivated Cropsonarableland TreeArea Fallowland
sprayer Pressurespray Garden Vine popdensity";
#delimit cr


foreach v of varlist $summary_variable_temp2     {
	egen x = mean(`v')  if year_start >=2017 & f_year<2014
	egen `v'_beforeL = mean(x)
	drop x
	egen x = mean(`v') if year_start >=2017 & f_year>=2014 & f_year <2019
	egen `v'_afterL =  mean(x)
	drop x
	gen `v'_temp = 0
	replace `v'_temp = (`v'_afterL-`v'_beforeL)/`v'_beforeL if `v'_beforeL!=0
	replace `v'_temp = 1 if `v'_beforeL==0 & `v'_afterL !=0
	}


#delimit ;
global ratio_variableL
"arable_temp  burnclc_arable_temp badday_arable_percent_temp
agri_high_temp  agri_low_temp daytime_temp nighttime_temp  Station2010_far_temp  Station2010_near_temp
Totalcultivated_temp Cropsonarableland_temp TreeArea_temp Fallowland_temp
sprayer_temp Pressurespray_temp Garden_temp Vine_temp popdensity_temp ";
#delimit cr


eststo treat_late: estpost sum    $ratio_variableL   if year_start >=2017  & f_year==2014




#delimit ;
 esttab treat_early_before  treat_early_after treat_early treat_late_before treat_late_after treat_late using "table/T1.rtf", replace
cells(" mean(fmt(%9.3g))" "sd(par) ")
mlabels("11-13" "14-19" "%" "11-13" "14-19" "%")
mgroups("Treated before 2016" "Treated after 2017", pattern(1 0 0 1 0 0))
unstack collabels(none)
keep(arable_temp  burnclc_arable_temp badday_arable_percent_temp Totalcultivated_temp
Cropsonarableland_temp TreeArea_temp Fallowland_temp  Garden_temp Vine_temp Pressurespray_temp popdensity_temp)
coeflabels(
arable_temp "# of Agricultural fire events"
burnclc_arable_temp "Agricultural burned areas (km^2)"
badday_arable_percent_temp "Air pollution rate on agricultural areas"
agri_high_temp "Fire events on high productivity lands"
agri_low_temp "Fire events on low productivity lands"
daytime_temp "Fire events during the day"
nighttime_temp "Fire incidences during the night"
Station2010_far_temp "Fire events far from the fire stations"
Station2010_near_temp "Fire events close to the fire stations"
sprayer_temp "# of sprayers"
Totalcultivated_temp "Total agricultural area (km^2)"
Cropsonarableland_temp "Crop area (km^2)"
TreeArea_temp "Tree area (km^2)"
Fallowland_temp "Fallow area (km^2)"
Garden_temp "Garden area (km^2)"
Vine_temp "Vine area (km^2)"
Pressurespray_temp "# of High pressure power sprayers"
popdensity_temp "Population density (persons per km^2)"
)
noobs rtf;
#delimit cr
