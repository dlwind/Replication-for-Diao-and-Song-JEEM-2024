set more off
graph drop _all
clear all


run "working_directory.do"


use main.dta


reghdfe badday_arable_percent land_registry rr tmean  if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum badday_arable_percent if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a1

reghdfe badday_forest_percent land_registry rr tmean  if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum badday_forest_percent if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a2

reghdfe badday_urban_percent land_registry rr tmean  if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum badday_urban_percent if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a3

esttab a1 a2 a3  , star(* 0.10 ** 0.05 *** 0.01)

#delimit ;
esttab a1 a2 a3 using "table/T5.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(land_registry rr tmean)
coeflabels(land_registry "Land Registry" rr "Total Rainfall" tmean "Avg. Temperature")
s(avg_dep year regionalunit obs,
label("Mean of Dep. Var." "Year FE" "Regional Unit FE" "Observations"))
mgroups("Air Pollution Rate", pattern(1 0 0))
mlabels("Agriculture" "Forest" "Urban")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr




reghdfe badday_arable_percent year_start_post* year_start_lead*  rr tmean  if f_year>2010 & f_year <2020  ,absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo a1x



global numplacebo 6
global numdynamic 5

did_multiplegt  badday_arable_percent       kallis_regionalunit_id f_year land_registry if f_year>2010 & f_year <2020 ,controls(tmean rr) robust_dynamic dynamic($numdynamic) placebo($numplacebo) breps(100) cluster(kallis_regionalunit_id )
* record did_multiplegt post estimates
matrix didm_b = e(estimates)
mat list didm_b
matrix didm_v = e(variances)
mat list didm_v

* get the skeleton whose values will be replaced
reghdfe badday_arable_percent  year_start_post* year_start_lead*   if f_year>2010 & f_year <2020  , absorb( i.kallis_regionalunit_id  i.f_year) vce(cluster kallis_regionalunit_id )
sum arable if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),0.01)'
estadd local weather "X"
estadd local regionalunit "X"
estadd local year "X"
matrix list e(V)
matrix new_v = e(V)
matrix new_b = e(b)
local npost = rowsof(didm_b)
forval i = 1(1)`npost' {
    mat new_v[`i',`i'] = didm_v[`i',1]
	mat new_b[1,`i'] = didm_b[`i',1]
}
mat list new_b
mat list new_v
mata: st_matrix("new_v", editmissing(st_matrix("new_v"), 0))
mata: st_matrix("new_b", editmissing(st_matrix("new_b"), 0))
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
* store (estadd locals are already in active e())
estimates store a4
* good to go, for post effects. not coded for pre and constant.
esttab a4, cells(b(fmt(3)) se(fmt(3) par))


#delimit ;
esttab a1x a4 using "table/TA5.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(year_start_post*)
coeflabels(year_start_post0 "same year effect" year_start_post1 "1st year effect"
year_start_post2 "2nd year effect" year_start_post3 "3rd year effect"
year_start_post4 "4th year effect" year_start_post5 "5th year effect")
s(avg_dep weather year regionalunit obs,
label("Mean of Dep. Var." "Weather Controls" "Year FE" "Regional Unit FE" "Observations"))
mgroups("% Air Pollution", pattern(1 0))
mlabels("Two-way" "DIDm")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr
