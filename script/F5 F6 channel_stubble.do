set more off
graph drop _all
clear all

run "working_directory.do"

use main_bymonth.dta

drop if region_startyear == 0



drop if f_year < 2011 | f_year >2019

* only stations that have recorded rr and tmean for all fire seaon
fcollapse (mean)FRP_high  FRP_low ,by ( f_month )

 
label variable FRP_high "Large Fire" 
label variable FRP_low "Small Fire"


label define label_mon 1 "Jan" 2 "Feb" 3 "Mar" 4  "Apr" 5 "May" 6 "Jun" 7 "Jul" 8 "Aug" 9 "Sep" 10 "Oct" 11 "Nov" 12 "Dec"

label values  f_month label_mon

twoway scatter FRP_high f_month, msymbol(square) msize(med) mcolor(blue) ||   scatter FRP_low f_month ,msymbol(triangle) msize(med) mcolor(cranberry)  ytitle("# of fire events")  graphregion(color(white)) bgcolor(white)    xtitle("") xlabel(1 "Jan" 2 "Feb" 3 "Mar" 4  "Apr" 5 "May" 6 "Jun" 7 "Jul" 8 "Aug" 9 "Sep" 10 "Oct" 11 "Nov" 12 "Dec")
graph export "figure/F5.png", replace





clear all
use main_bymonth.dta
drop if region_startyear == 0

* further restrict to fires near cities makes no difference
tempname myresults4
postfile `myresults4' f_month high high_upperbound high_lowerbound low  low_upperbound low_lowerbound using myresults4.dta ,replace
gen fake_month=f_month
replace f_month=fake_month*7-6

forval i =1(7)78 {

	reghdfe lnFRP_high  rr tmean   land_registry if f_year>=2011 & f_year <=2019 & f_month == `i', absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )
	global high `=_b[land_registry]'
	global high_upperbound (`=_b[land_registry]+2*_se[land_registry]')
	global high_lowerbound  (`=_b[land_registry]-2*_se[land_registry]')
	post `myresults4' (`i') ($high) ($high_upperbound) ($high_lowerbound) (.) (.) (.)
	
	reghdfe lnFRP_low   rr tmean  land_registry if f_year>=2011 & f_year <=2019 & f_month == `i' , absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )
	global low `=_b[land_registry]'
	global low_upperbound (`=_b[land_registry]+2*_se[land_registry]')
	global low_lowerbound  (`=_b[land_registry]-2*_se[land_registry]')
	
	post `myresults4' (`i'+2) (.) (.) (.) ($low) ($low_upperbound) ($low_lowerbound)
}

postclose `myresults4' 
use myresults4, clear
sort f_month
label variable high "Large Fire" 
label variable low "Small Fire"



label define f_month 1" " 2 "Jan" 3" " ///
					 8" " 9 "Feb" 10" " ///
					 15" " 16 "Mar" 17" " ///
					 22" " 23 "Apr" 24" " ///
					 29" " 30 "May" 31" " ///
					 36" " 37 "Jun" 38" " ///
					 43" " 44 "Jul" 45" " ///
					 50" " 51 "Aug" 52" " ///
					 57" " 58 "Sep" 59" " ///
					 64" " 65 "Oct" 66" " ///
					 71" " 72 "Nov" 73" " ///
					 78" " 79 "Dec" 80" " ///
		 
label values  f_month f_month

#delimit ;
twoway 
( rcap high_upperbound  high_lowerbound f_month , lcolor(black) ) 
(scatter high f_month , msymbol(square) msize(med) mcolor(blue))
( rcap low_upperbound  low_lowerbound f_month , lcolor(black) )
(scatter low f_month , msymbol(triangle) msize(med) mcolor(cranberry)),
ytitle("% changes in the # fire events")  
graphregion(color(white)) bgcolor(white) 
title("Effect of Land Registry on # of Agri. Fire Events") 
xtitle("") xlabel(1(1)3 8(1)10 15(1)17 22(1)24 29(1)31 36(1)38 43(1)45 50(1)52 57(1)59 64(1)66 71(1)73 78(1)80, valuelabel) xlabel(,tlength(0)) xscale(range(0 80) titlegap(1))
legend( order(2 4 1) label(2 "Coefficents for Large Fires") label (4 "Coefficents for  Small Fires") label(1 "95% Confidence Interval") 	) 
 ;
#delimit cr
graph export "figure/F6.png", replace


