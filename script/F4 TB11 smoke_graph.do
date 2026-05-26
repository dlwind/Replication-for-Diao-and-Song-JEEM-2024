set more off
graph drop _all
clear all

run "working_directory.do"

use main.dta
drop if region_startyear == 0


global lead_year 4
global lead_year2 5
global post_year 5
global post_year2 5



tempname myresults4
postfile `myresults4' year coeff upper lower using myresults4.dta ,replace
reghdfe badday_arable_percent   rr tmean  year_start_lead* year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )

post `myresults4' (`=-5') (`=_b[year_start_leadinfi]')  (`=_b[year_start_leadinfi]+2.0*_se[year_start_leadinfi]') (`=_b[year_start_leadinfi]-2.0*_se[year_start_leadinfi]')

forval v = 0(1)$post_year {

	post `myresults4' (`=`v'') (`=_b[year_start_post`v']')  (`=_b[year_start_post`v']+2.0*_se[year_start_post`v']') (`=_b[year_start_post`v']-2.0*_se[year_start_post`v']')
}
forval v = 1(1)$lead_year {
	post `myresults4' (`=-`v'') (`=_b[year_start_lead`v']')  (`=_b[year_start_lead`v']+2.0*_se[year_start_lead`v']') (`=_b[year_start_lead`v']-2.0*_se[year_start_lead`v']')
}

postclose `myresults4' 
use myresults4, clear
sort year
label  value year year
label define year  -5 "{&le}-5"  



*learn graph here: https://jensfoerderer.wordpress.com/2019/01/23/how-to-make-clean-difference-in-differences-graphs-in-stata/
#delimit ;
twoway (scatter coeff year , msymbol(S) ) 
       (rcap upper  lower year ) (line coeff year )	 ,
        graphregion(margin(large)) 
        title(" ") 
        yscale(r(-0.3(0.1)0.3))  ylabel(-0.3(0.1)0.3)
        xlabel(-$lead_year2(1)$post_year2, valuelabel ) 
		xtitle("Year relative to the start of land registry ")
		title("Treatment Effects of Land Registry")
 		xline(0, lcolor(teal) lpattern(dash))
		yline(0, lcolor(teal) lpattern(dash))
legend( order(1 2) label(1 "% Air Pollution") label(2 "95% Confidence Interval") pos(6) col(2)		) 
        graphregion(color(white)) bgcolor(white) 
        ytitle("") ;
#delimit cr
graph export "figure/F4.png", replace



clear all
use main.dta
drop if region_startyear == 0

tempname myresults4
postfile `myresults4' quant effect upperbound lowerbound using myresults4.dta ,replace
forval i =1(1)4 {

	reghdfe badday_arable_percent_quant`i'    rr tmean     land_registry if f_year>=2011 & f_year <=2019, absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )
	global effect `=_b[land_registry]'
	global upperbound (`=_b[land_registry]+2*_se[land_registry]')
	global lowerbound  (`=_b[land_registry]-2*_se[land_registry]')

	post `myresults4' (`i') ($effect ) ($upperbound) ($lowerbound)
}

postclose `myresults4' 
use myresults4, clear
sort quant
label variable effect "Air Pollution Rate" 
label define label_effect 1 "1st Quantile" 2 "2nd Quantile" 3 "3rd Quantile" 4  "4th Quantile" 
label values  quant label_quant


#delimit ;
twoway (scatter effect quant, msymbol(circle) msize(middle) mcolor(black))
( rcap upperbound  lowerbound quant, lcolor(black) ) ,
ytitle("% change in the # of Days")  
title("Effect of Land Registry on Air Quality")
xscale(r(0(1)5))
xtitle("Estimated PM2.5 (µg/m{superscript:3})") xlabel(1 "0-15" 2 "15-25" 3 "25-37.5" 4  "> 37.5"  )
legend( order(1 2 ) label(1 "Coefficients for Air Pollution") label(2 "95% Confidence Interval") pos(6) col(2)	) 
graphregion(color(white)) bgcolor(white) 
 ;
#delimit cr

graph export "figure/FB11.png", replace

