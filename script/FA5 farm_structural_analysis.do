set more off
graph drop _all
clear all


cd "/Users/liang/Dropbox/Greek Arson/Replication JEEM private"



use farm_structure_panel.dta

gen avg_hire_workday2016 = (workday_total2016-workday_house2016)/holding_uaa2016
gen avg_hire_workday2013 = (workday_total2013-workday_house2013)/holding_uaa2013

gen avg_hire_employee2016 = (employee_total2016-employee_house2016)/holding_uaa2016
gen avg_hire_employee2013 = (employee_total2013-employee_house2013)/holding_uaa2013

gen avg_employee_house2016 = (employee_house2016)/holding_uaa2016
gen avg_employee_house2013 = (employee_house2013)/holding_uaa2013

gen ratio_avg_house_employee = avg_employee_house2016/avg_employee_house2013
gen ratio_holding = holding_uaa2016/holding_uaa2013
gen ratio_avg_hire_workday = avg_hire_workday2016/avg_hire_workday2013
gen ratio_avg_hire_employee = avg_hire_employee2016/avg_hire_employee2013

gen ratio_employee = employee_total2016/employee_total2013 
gen ratio_hire_employee = (employee_total2016-employee_house2016)/(employee_total2013 -employee_house2013 )
gen ratio_workday = workday_total2016/workday_total2013 
gen ratio_hire_workday = (workday_total2016-workday_house2016)/(workday_total2013 -workday_house2013 )
gen ratio_avg_area = avg_holding2016/avg_holding2013
gen land_registry =0
replace land_registry =1 if inlist(region_startyear,2014,2015)

 
tempname myresults4
postfile `myresults4' f_month high high_upperbound high_lowerbound low  low_upperbound low_lowerbound using myresults4.dta ,replace
*gen fake_month=f_month
*replace f_month=fake_month*7-6


sum ratio_avg_hire_employee if land_registry == 1
global high `=r(mean)'
global high_upperbound (`=r(mean)+1*r(sd)')
global high_lowerbound (`=r(mean)-1*r(sd)')
post `myresults4' (6) ($high) ($high_upperbound) ($high_lowerbound) (.) (.) (.)
sum ratio_avg_hire_employee if land_registry == 0
global low `=r(mean)'
global low_upperbound (`=r(mean)+1*r(sd)')
global low_lowerbound (`=r(mean)-1*r(sd)')
post `myresults4' (8) (.) (.) (.) ($low) ($low_upperbound) ($low_lowerbound)


sum ratio_avg_hire_workday if land_registry == 1
global high `=r(mean)'
global high_upperbound (`=r(mean)+1*r(sd)')
global high_lowerbound (`=r(mean)-1*r(sd)')
post `myresults4' (20) ($high) ($high_upperbound) ($high_lowerbound) (.) (.) (.)
sum ratio_avg_hire_workday if land_registry == 0
global low `=r(mean)'
global low_upperbound (`=r(mean)+1*r(sd)')
global low_lowerbound (`=r(mean)-1*r(sd)')
post `myresults4' (22) (.) (.) (.) ($low) ($low_upperbound) ($low_lowerbound)


sum ratio_avg_area if land_registry == 1
global high `=r(mean)'
global high_upperbound (`=r(mean)+1*r(sd)')
global high_lowerbound (`=r(mean)-1*r(sd)')
post `myresults4' (34) ($high) ($high_upperbound) ($high_lowerbound) (.) (.) (.)
sum ratio_avg_area if land_registry == 0
global low `=r(mean)'
global low_upperbound (`=r(mean)+1*r(sd)')
global low_lowerbound (`=r(mean)-1*r(sd)')
post `myresults4' (36) (.) (.) (.) ($low) ($low_upperbound) ($low_lowerbound)


sum ratio_holding if land_registry == 1
global high `=r(mean)'
global high_upperbound (`=r(mean)+1*r(sd)')
global high_lowerbound (`=r(mean)-1*r(sd)')
post `myresults4' (44) ($high) ($high_upperbound) ($high_lowerbound) (.) (.) (.)
sum ratio_holding if land_registry == 0
global low `=r(mean)'
global low_upperbound (`=r(mean)+1*r(sd)')
global low_lowerbound (`=r(mean)-1*r(sd)')
post `myresults4' (46) (.) (.) (.) ($low) ($low_upperbound) ($low_lowerbound)


postclose `myresults4' 
use myresults4, clear
sort f_month
label variable high "Land Registry" 
label variable low "No Land Registry"


label define f_month 6" " 7 "Employees per Farm " 8" " ///
					20" " 21 "Workdays per Farm" 22" " ///
					 34" " 35 "Area per Farm" 36" " ///
					 44" " 45 "# of Farms" 46" " ///
					 
label values  f_month f_month

#delimit ;
twoway 
( rcap high_upperbound  high_lowerbound f_month , lcolor(black) ) 
(scatter high f_month ,  msymbol(square) msize(med) mcolor(blue))
( rcap low_upperbound  low_lowerbound f_month , lcolor(black) )
(scatter low f_month , msymbol(triangle) msize(med) mcolor(cranberry)), 
ytitle("%Δ between 2013 and 2016")  
graphregion(color(white)) bgcolor(white) 
title("Labor and Land Holding across Treatments")   yscale(range(0(0.5)2))  yline(1,lpattern(dash)) 
xtitle("") xlabel(6(1)8  20(1)21  34(1)36 44(1)46, valuelabel)   xlabel(,tlength(0)) xscale(range(0 50) titlegap(1))
legend( order(2 4 1) label(2 "Regions with Land Registry") label (4 "Regions without Land Registry") label(1 "One Standard Deviation") pos(6) col(2)	) 
 ;
#delimit cr

graph export "figure/FA5.png", replace
