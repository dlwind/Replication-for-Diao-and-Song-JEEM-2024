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

clear all
use regional_temp.dta
tempname myresults4
postfile `myresults4' year coeff upper lower using myresults4.dta ,replace
reghdfe lnsprayer    year_start_lead* year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )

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
        yscale(r(-2.5(0.5)1))  ylabel(-2(1)1)
        xlabel(-$lead_year2(1)$post_year2, valuelabel ) xtitle("Year relative to the start of land registry ") 
 		xline(0, lcolor(teal) lpattern(dash))
		yline(0, lcolor(teal) lpattern(dash))
legend( order(1 2) label(1 "# of Sprayers, Log") label(2 "95% Confidence Interval") on position(6) row(1) col(2)	) 
        graphregion(color(white)) bgcolor(white) 
        ytitle("") ;
#delimit cr

graph export "figure/FB14equip_sprayer.png", replace




clear all
use main.dta
drop if region_startyear == 0
tempname myresults4
postfile `myresults4' year coeff upper lower using myresults4.dta ,replace
reghdfe lnPowersprayersofhighpressure1    year_start_lead* year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )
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
        yscale(r(-2.5(0.5)1))  ylabel(-2(1)1)
        xlabel(-$lead_year2(1)$post_year2, valuelabel ) xtitle("Year relative to the start of land registry ") 
 		xline(0, lcolor(teal) lpattern(dash))
		yline(0, lcolor(teal) lpattern(dash))
legend( order(1 2) label(1 "# of High Pressure Sprayers, Log") label(2 "95% Confidence Interval") 	on position(6) row(1) col(2)	) 
        graphregion(color(white)) bgcolor(white) 
        ytitle("") ;
#delimit cr

graph export "figure/FB14equip_highpressure.png", replace

