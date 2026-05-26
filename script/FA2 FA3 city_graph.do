set more off
graph drop _all
clear all

run "working_directory.do"

use main.dta
drop if region_startyear == 0

tempname myresults4
postfile `myresults4' quant effect upperbound lowerbound using myresults4.dta ,replace
forval i =1(1)4 {

	reghdfe lnStation_city2019_far`i'    rr tmean     land_registry if f_year>=2011 & f_year <=2019, absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )
	global effect `=_b[land_registry]'
	global upperbound (`=_b[land_registry]+2*_se[land_registry]')
	global lowerbound  (`=_b[land_registry]-2*_se[land_registry]')

	post `myresults4' (`i') ($effect ) ($upperbound) ($lowerbound)
}

postclose `myresults4' 
use myresults4, clear
sort quant
label variable effect "%Δ in # of Agri. Fires" 
label define label_effect 1 "0-10 km" 2 "10-20 km" 3 "20-30 km" 4  ">30 km" 
label values  quant label_quant


#delimit ;
twoway (scatter effect quant, msymbol(circle) msize(middle) mcolor(black))
( rcap upperbound  lowerbound quant, lcolor(black) ) ,
ytitle("%Δ in the number of Agricultural Fires")  
title("")
xscale(r(0(1)5)) xlabel(1 "0-10 km" 2 "10-20 km" 3 "20-30 km" 4  ">30 km" )
xtitle("Distance to the Nearest Settlement") yscale(r(-0.4(0.2)0.4))  ylabel(-0.4(0.2)0.4)
legend( order(1 2 ) label(1 "Coefficients on Land Registry") label(2 "95% Confidence Interval") pos(6) col(2)	) 
graphregion(color(white)) bgcolor(white) 
 ;
#delimit cr

graph export "figure/FA2.png", replace



clear
use main.dta
drop if region_startyear == 0

tempname myresults4
postfile `myresults4' quant effect upperbound lowerbound using myresults4.dta ,replace
forval i =1(1)4 {

	reghdfe lnStation_city2019_near`i'    rr tmean     land_registry if f_year>=2011 & f_year <=2019, absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )
	global effect `=_b[land_registry]'
	global upperbound (`=_b[land_registry]+2*_se[land_registry]')
	global lowerbound  (`=_b[land_registry]-2*_se[land_registry]')

	post `myresults4' (`i') ($effect ) ($upperbound) ($lowerbound)
}

postclose `myresults4' 
use myresults4, clear
sort quant
label variable effect "%Δ in the number of Agricultural Fires" 
label define label_effect 1 "0-10 km" 2 "10-20 km" 3 "20-30 km" 4  ">30 km" 
label values  quant label_quant


#delimit ;
twoway (scatter effect quant, msymbol(circle) msize(middle) mcolor(black))
( rcap upperbound  lowerbound quant, lcolor(black) ) ,
ytitle("%Δ in # of Agri. Fires")  
title("")
xscale(r(0(1)5)) xlabel(1 "0-10 km" 2 "10-20 km" 3 "20-30 km" 4  ">30 km" )
xtitle("Distance to the Nearest Settlement") yscale(r(-0.4(0.2)0.4))  ylabel(-0.4(0.2)0.4)
legend( order(1 2 ) label(1 "Coefficients on Land Registry") label(2 "95% Confidence Interval") pos(6) col(2)	) 
graphregion(color(white)) bgcolor(white) 
 ;
#delimit cr

graph export "figure/FA3.png", replace





