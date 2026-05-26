set more off
graph drop _all
clear all

run "working_directory.do"


global lead_year 4
global lead_year2 5
global post_year 5
global post_year2 5

clear
use main.dta
drop if region_startyear == 0
tempname myresults4
postfile `myresults4' year coeff upper lower using myresults4.dta ,replace
reghdfe ln_totalcultivated    year_start_lead* year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )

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
        yscale(r(-0.5(0.5)2)) ylabel(-0.5(0.5)2)
        xlabel(-$lead_year2(1)$post_year2, valuelabel ) xtitle("Year relative to the start of land registry ") 
 		xline(0, lcolor(teal) lpattern(dash))
		yline(0, lcolor(teal) lpattern(dash))
legend( order(1 2) label(1 "Total Agricultural Area, Log") label(2 "95% Confidence Interval") 	on position(6) row(1) col(2)	) 
        graphregion(color(white)) bgcolor(white) 
        ytitle("") ;
#delimit cr

graph export "figure/FB13area_total.png", replace



clear
use main.dta
drop if region_startyear == 0
tempname myresults4
postfile `myresults4' year coeff upper lower using myresults4.dta ,replace
reghdfe ln_CropArea    year_start_lead* year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )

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
        yscale(r(-0.5(0.5)2)) ylabel(-0.5(0.5)2)
        xlabel(-$lead_year2(1)$post_year2, valuelabel ) xtitle("Year relative to the start of land registry ") 
 		xline(0, lcolor(teal) lpattern(dash))
		yline(0, lcolor(teal) lpattern(dash))
legend( order(1 2) label(1 "Crop Area, Log") label(2 "95% Confidence Interval") 	on position(6) row(1) col(2)	) 
        graphregion(color(white)) bgcolor(white) 
        ytitle("") ;
#delimit cr

graph export "figure/FB13area_crop.png", replace


clear
use main.dta
drop if region_startyear == 0
tempname myresults4
postfile `myresults4' year coeff upper lower using myresults4.dta ,replace
reghdfe ln_Areaundertree    year_start_lead* year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )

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
        yscale(r(-0.5(0.5)2)) ylabel(-0.5(0.5)2)
        xlabel(-$lead_year2(1)$post_year2, valuelabel ) xtitle("Year relative to the start of land registry ") 
 		xline(0, lcolor(teal) lpattern(dash))
		yline(0, lcolor(teal) lpattern(dash))
legend( order(1 2) label(1 "Tree Area, Log") label(2 "95% Confidence Interval") 	on position(6) row(1) col(2)	)  
        graphregion(color(white)) bgcolor(white) 
        ytitle("") ;
#delimit cr

graph export "figure/FB13area_tree.png", replace



clear
use main.dta
drop if region_startyear == 0
tempname myresults4
postfile `myresults4' year coeff upper lower using myresults4.dta ,replace
reghdfe ln_Fallow    year_start_lead* year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )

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
        yscale(r(-0.5(0.5)2))  ylabel(-0.5(0.5)2)
        xlabel(-$lead_year2(1)$post_year2, valuelabel ) xtitle("Year relative to the start of land registry ") 
 		xline(0, lcolor(teal) lpattern(dash))
		yline(0, lcolor(teal) lpattern(dash))
legend( order(1 2) label(1 "Fallow Area, Log") label(2 "95% Confidence Interval") 	on position(6) row(1) col(2)	) 
        graphregion(color(white)) bgcolor(white) 
        ytitle("") ;
#delimit cr

graph export "figure/FB13area_fallow.png", replace





clear
use main.dta
drop if region_startyear == 0
tempname myresults4
postfile `myresults4' year coeff upper lower using myresults4.dta ,replace
reghdfe ln_Vine    year_start_lead* year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )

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
        yscale(r(-0.5(0.5)2)) ylabel(-0.5(0.5)2)
        xlabel(-$lead_year2(1)$post_year2, valuelabel ) xtitle("Year relative to the start of land registry ") 
 		xline(0, lcolor(teal) lpattern(dash))
		yline(0, lcolor(teal) lpattern(dash))
legend( order(1 2) label(1 "Vine Area, Log") label(2 "95% Confidence Interval") 	on position(6) row(1) col(2)	)  
        graphregion(color(white)) bgcolor(white) 
        ytitle("") ;
#delimit cr

graph export "figure/FB13area_vine.png", replace





clear
use main.dta
drop if region_startyear == 0
tempname myresults4
postfile `myresults4' year coeff upper lower using myresults4.dta ,replace
reghdfe ln_Garden    year_start_lead* year_start_post* if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year ) vce(cluster kallis_regionalunit_id )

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
        yscale(r(-0.5(0.5)2)) ylabel(-0.5(0.5)2)
        xlabel(-$lead_year2(1)$post_year2, valuelabel ) xtitle("Year relative to the start of land registry ") 
 		xline(0, lcolor(teal) lpattern(dash))
		yline(0, lcolor(teal) lpattern(dash))
legend( order(1 2) label(1 "Garden Area, Log") label(2 "95% Confidence Interval") 	on position(6) row(1) col(2)	) 
        graphregion(color(white)) bgcolor(white) 
        ytitle("") ;
#delimit cr

graph export "figure/FB13area_garden.png", replace

