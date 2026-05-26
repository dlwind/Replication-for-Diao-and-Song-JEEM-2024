set more off
graph drop _all
clear all

run "working_directory.do"

use main.dta
drop if region_startyear == 0

sort kallis_regionalunit_id f_year
by kallis_regionalunit_id: gen cap_all_amount_yearly_change = cap_all_amount/cap_all_amount[_n-1]
* keep kallis_regionalunit_id f_year cap*
* sort cap_all_amount_yearly_change
egen cap_all_amount_2019 = max(cond(f_year==2019,cap_all_amount,.)) , by(kallis_regionalunit_id)
egen cap_all_amount_2018 = max(cond(f_year==2018,cap_all_amount,.)) , by(kallis_regionalunit_id)
gen cap_all_amount_ratio = cap_all_amount_2019/cap_all_amount

quietly sort cap_all_amount_ratio
* extreme outliers: subsidy for Attica region drop by 80% in 2019, while  other regions drop by less than 60%
* only need to exclude 901, 902, 904 in 2019. exlucding 903, 905 in 2019 is fine. exluding all 904 is also fine.
replace cap_all_amount = . if inlist(kallis_regionalunit_id,904,902,901,905) & f_year ==2019
replace cap_green_amount = . if inlist(kallis_regionalunit_id,904,902,901,905) & f_year ==2019
replace cap_bps_amount = . if inlist(kallis_regionalunit_id,904,902,901,905) & f_year ==2019
replace cap_all_amount = . if cap_all_amount<0
replace cap_all_amount_ratio = cap_all_amount_2018/cap_all_amount

foreach v of varlist cap* {

	gen ln`v' = ln(1+`v')
	}
eststo a1x: reghdfe lncap_all_amount year_start_post* year_start_lead*  rr tmean  if f_year>2013 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )


did_multiplegt_old  lncap_all_amount        kallis_regionalunit_id f_year land_registry if f_year>2013 & f_year <2020 , robust_dynamic  dynamic(4) placebo(2) breps(100) cluster(kallis_regionalunit_id ) 
* record did_multiplegt post estimates
matrix didm_b = e(estimates) 
mat list didm_b
matrix didm_v = e(variances)
mat list didm_v

* get the skeleton whose values will be replaced
eststo a1: reghdfe lncap_all_amount year_start_post0  year_start_post1 year_start_post2 year_start_post3 year_start_post4 year_start_lead1 year_start_lead2 year_start_lead3 year_start_lead4 if f_year>2013 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum cap_all_amount if f_year>2013 & f_year <2020
estadd local avg_dep `=round(r(mean)/1000000,0.01)', replace
estadd local weather "X", replace
estadd local regionalunit "X", replace
estadd local year "X", replace


matrix list e(V)
matrix new_v = e(V)
matrix new_b = e(b)
forval i = 1(1)7 {
    mat new_v[`i',`i'] = didm_v[`i',1]
	mat new_b[1,`i'] = didm_b[`i',1]
}
mat list new_b
mat list new_v
* replace variance
capture program drop myrepost
program myrepost, eclass
ereturn repost V = `1'
end
myrepost new_v

* replace beta
capture program drop myrepost
program myrepost, eclass
ereturn repost b = `1'
end
myrepost new_b
* replace stored estimates
estimates store a1
* good to go, for post effects. not coded for pre and constant.
esttab a1, cells(b(fmt(3)) se(fmt(3) par))




did_multiplegt_old  lncap_bps_amount        kallis_regionalunit_id f_year land_registry if f_year>2015 & f_year <2020 , robust_dynamic  dynamic(2) placebo(1) breps(100) cluster(kallis_regionalunit_id ) 
* record did_multiplegt post estimates
matrix didm_b = e(estimates) 
mat list didm_b
matrix didm_v = e(variances)
mat list didm_v

* get the skeleton whose values will be replaced
eststo a2: reghdfe lncap_bps_amount year_start_post0  year_start_post1 year_start_post2  year_start_lead1 year_start_lead2  if f_year>2013 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum cap_bps_amount  if f_year>2015 & f_year <2020
estadd local avg_dep `=round(r(mean)/1000000,0.01)', replace
estadd local weather "X", replace
estadd local regionalunit "X", replace
estadd local year "X", replace


matrix list e(V)
matrix new_v = e(V)
matrix new_b = e(b)
forval i = 1(1)4 {
    mat new_v[`i',`i'] = didm_v[`i',1]
	mat new_b[1,`i'] = didm_b[`i',1]
}
mat list new_b
mat list new_v
* replace variance
capture program drop myrepost
program myrepost, eclass
ereturn repost V = `1'
end
myrepost new_v

* replace beta
capture program drop myrepost
program myrepost, eclass
ereturn repost b = `1'
end
myrepost new_b
* replace stored estimates
estimates store a2
* good to go, for post effects. not coded for pre and constant.
esttab a2, cells(b(fmt(3)) se(fmt(3) par))




did_multiplegt_old  lncap_green_amount        kallis_regionalunit_id f_year land_registry if f_year>2015 & f_year <2020 , robust_dynamic  dynamic(2) placebo(1) breps(100) cluster(kallis_regionalunit_id ) 
* record did_multiplegt post estimates
matrix didm_b = e(estimates) 
mat list didm_b
matrix didm_v = e(variances)
mat list didm_v

* get the skeleton whose values will be replaced
eststo a3: reghdfe lncap_green_amount year_start_post0  year_start_post1 year_start_post2  year_start_lead1 year_start_lead2  if f_year>2013 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum cap_green_amount  if f_year>2015 & f_year <2020
estadd local avg_dep `=round(r(mean)/1000000,0.01)', replace
estadd local weather "X", replace
estadd local regionalunit "X", replace
estadd local year "X", replace


matrix list e(V)
matrix new_v = e(V)
matrix new_b = e(b)
forval i = 1(1)4 {
    mat new_v[`i',`i'] = didm_v[`i',1]
	mat new_b[1,`i'] = didm_b[`i',1]
}
mat list new_b
mat list new_v
* replace variance
capture program drop myrepost
program myrepost, eclass
ereturn repost V = `1'
end
myrepost new_v

* replace beta
capture program drop myrepost
program myrepost, eclass
ereturn repost b = `1'
end
myrepost new_b
* replace stored estimates
estimates store a3
* good to go, for post effects. not coded for pre and constant.
esttab a3, cells(b(fmt(3)) se(fmt(3) par))



eststo a1x: reghdfe lncap_all_amount year_start_post* year_start_lead*    if f_year>2013 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum cap_all_amount if f_year>2013 & f_year <2020
estadd local avg_dep `=round(r(mean)/1000000,0.01)', replace
estadd local weather "X", replace
estadd local regionalunit "X", replace
estadd local year "X", replace
estadd local obs `r(N)', replace
*reghdfe ln_arable   land_registry,absorb( i.kallis_regionalunit_id i.f_year)

eststo a2x: reghdfe lncap_bps_amount year_start_post* year_start_lead*    if f_year>2015 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum cap_bps_amount if f_year>2015 & f_year <2020
estadd local avg_dep `=round(r(mean)/1000000,0.01)', replace
estadd local weather "X", replace
estadd local regionalunit "X", replace
estadd local year "X", replace
estadd local obs `r(N)', replace
*reghdfe ln_arable   land_registry,absorb( i.kallis_regionalunit_id i.f_year)

eststo a3x: reghdfe lncap_green_amount year_start_post* year_start_lead*    if f_year>2015 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum cap_green_amount if f_year>2015 & f_year <2020
estadd local avg_dep `=round(r(mean)/1000000,0.01)', replace
estadd local weather "X", replace
estadd local regionalunit "X", replace
estadd local year "X", replace
estadd local obs `r(N)', replace
*reghdfe ln_arable   land_registry,absorb( i.kallis_regionalunit_id i.f_year)


esttab a1x a1 a2x a2 a3x a3


#delimit ;
esttab a1x a1 a2x a2 a3x a3   using "figure/table_cap2.tex",replace  star(* 0.10 ** 0.05 *** 0.01) 
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g))) 
keep(year_start_post0 year_start_post1 year_start_post2 year_start_post3 year_start_post4 ) 
coeflabels( year_start_post0 "same year effect" year_start_post1 "1st year effect" year_start_post2 "2nd year effect" year_start_post3 "3rd year effect" year_start_post4 "4th year effect"  ) 
s(avg_dep  year   regionalunit obs  , 
label("Mean of Dep. Var."  "Year FE"  "Regional Unit FE"  "Observations" )) 
 prehead("		\hline\hline  &\multicolumn{2}{c}{Log, ALL CAP} &\multicolumn{2}{c}{Log, BPS} &\multicolumn{2}{c}{Log, Green} \\ \cmidrule(lr){2-3}\cmidrule(lr){4-5}\cmidrule(lr){6-7} ") 
 postfoot(" ")
 collabels(none) mlabels( "Two-way" "DIDm" "Two-way"  "DIDm" "Two-way"  "DIDm" )  nodepvars eqlabels(none) 
 label lines substitute(\_ _) se booktabs ; 
#delimit cr




replace cap_all_amount = cap_all_amount/1000000
tempname myresults4
postfile `myresults4' f_month high high_upperbound high_lowerbound mid  mid_upperbound mid_lowerbound low  low_upperbound low_lowerbound using myresults4.dta ,replace
*gen fake_month=f_month
*replace f_month=fake_month*7-6


sum cap_all_amount if year_start >1 & year_start <=2016 & f_year == 2014
global high `=r(mean)'
global high_upperbound (`=r(mean)+r(sd)')
global high_lowerbound (`=r(mean)-r(sd)')
post `myresults4' (6) ($high) ($high_upperbound) ($high_lowerbound) (.) (.) (.) (.) (.) (.)
sum cap_all_amount if year_start >1 & year_start <=2016 & f_year == 2017
global mid `=r(mean)'
global mid_upperbound (`=r(mean)+r(sd)')
global mid_lowerbound (`=r(mean)-r(sd)')
post `myresults4' (7) (.) (.) (.) ($mid) ($mid_upperbound) ($mid_lowerbound) (.) (.) (.)
sum cap_all_amount if year_start >1 & year_start <=2016 & f_year == 2019
global low `=r(mean)'
global low_upperbound (`=r(mean)+r(sd)')
global low_lowerbound (`=r(mean)-r(sd)')
post `myresults4' (8) (.) (.) (.) (.) (.) (.) ($low) ($low_upperbound) ($low_lowerbound)


sum cap_all_amount if year_start >=2017 & f_year == 2014
global high `=r(mean)'
global high_upperbound (`=r(mean)+r(sd)')
global high_lowerbound (`=r(mean)-r(sd)')
post `myresults4' (20) ($high) ($high_upperbound) ($high_lowerbound) (.) (.) (.) (.) (.) (.)
sum cap_all_amount if year_start >=2017 & f_year == 2017
global mid `=r(mean)'
global mid_upperbound (`=r(mean)+r(sd)')
global mid_lowerbound (`=r(mean)-r(sd)')
post `myresults4' (21) (.) (.) (.) ($mid) ($mid_upperbound) ($mid_lowerbound) (.) (.) (.)
sum cap_all_amount if year_start >=2017 & f_year == 2019
global low `=r(mean)'
global low_upperbound (`=r(mean)+r(sd)')
global low_lowerbound (`=r(mean)-r(sd)')
post `myresults4' (22) (.) (.) (.) (.) (.) (.) ($low) ($low_upperbound) ($low_lowerbound)



sum cap_all_amount if year_start ==1 & f_year == 2014
global high `=r(mean)'
global high_upperbound (`=r(mean)+r(sd)')
global high_lowerbound (`=r(mean)-r(sd)')
post `myresults4' (34) ($high) ($high_upperbound) ($high_lowerbound) (.) (.) (.) (.) (.) (.)
sum cap_all_amount if year_start ==1 & f_year == 2017
global mid `=r(mean)'
global mid_upperbound (`=r(mean)+r(sd)')
global mid_lowerbound (`=r(mean)-r(sd)')
post `myresults4' (35) (.) (.) (.) ($mid) ($mid_upperbound) ($mid_lowerbound) (.) (.) (.)
sum cap_all_amount if year_start ==1 & f_year == 2019
global low `=r(mean)'
global low_upperbound (`=r(mean)+r(sd)')
global low_lowerbound (`=r(mean)-r(sd)')
post `myresults4' (36) (.) (.) (.) (.) (.) (.) ($low) ($low_upperbound) ($low_lowerbound)





postclose `myresults4' 
use myresults4, clear
sort f_month
label variable high "2014" 
label variable mid "2017" 
label variable low "2019"


label define f_month 6" " 7 "Early Treated" 8" " ///
					20" " 21 "Late Treated" 22" " ///
					 34" " 35 "Not Treated" 36" " ///
					 
label values  f_month f_month

#delimit ;
twoway 
( rcap high_upperbound  high_lowerbound f_month , lcolor(black) ) 
(scatter high f_month ,  msymbol(square) msize(med) mcolor(red))
( rcap mid_upperbound  mid_lowerbound f_month , lcolor(black) )
(scatter mid f_month , msymbol(triangle) msize(med) mcolor(blue))
( rcap low_upperbound  low_lowerbound f_month , lcolor(black) )
(scatter low f_month , msymbol(circle) msize(med) mcolor(green)), 
ytitle("Average amount of Agri. Subsidy (million euros)")  
graphregion(color(white)) bgcolor(white) 
title("Agricultural Subsidy across Treatments ")   yscale(range(0(0.5)2))  yline(1,lpattern(dash)) 
xtitle("") xlabel(6(1)8  20(1)21  34(1)36 , valuelabel)   xlabel(,tlength(0)) xscale(range(0 50) titlegap(1))
legend( row(4)  order(2 4 6 1) label(2 "2014") label (4 "2017") label(6 "2019") label(1 "One Standard Deviation") pos(6) col(2)	) 
 ;
#delimit cr

graph export "figure/FA1.png", replace

