set more off
graph drop _all
clear all


run "working_directory.do"


use regional_temp.dta
drop if region_startyear == 0
global numplacebo 6

global numdynamic 4


by f_year, sort: sum ln_Vine ln_Garden ln_totalcultivated ln_CropArea ln_Areaundertree  ln_Fallow

reghdfe ln_totalcultivated   land_registry    if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Totalcultivatedagriculturalan  if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c1


reghdfe  ln_CropArea  land_registry if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Cropsonarableland   if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c2


reghdfe ln_Areaundertree   land_registry  if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Areasundertreescompactplant    if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c3


reghdfe ln_Fallow    land_registry  if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Fallowland    if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c4


reghdfe  ln_Vine land_registry  if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Vinesgrapesandraisins    if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c5


reghdfe ln_Garden   land_registry  if f_year>2010 & f_year <2020,absorb( i.kallis_regionalunit_id i.f_year) vce(cluster kallis_regionalunit_id )
sum Gardenarea1    if f_year>2010 & f_year <2020
estadd local avg_dep `=round(r(mean),1)'
estadd local regionalunit "X"
estadd local year "X"
estadd local obs `e(N)'
eststo c6


esttab c1 c2 c3 c4 c5 c6 ,star(* 0.10 ** 0.05 *** 0.01) se

#delimit ;
esttab c1 c2 c3 c4 c5 c6 using "table/T6.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep(land_registry)
coeflabels(land_registry "Land Registry")
s(avg_dep year regionalunit obs,
label("Mean of Dep. Var." "Year FE" "Regional Unit FE" "Observations"))
mlabels("All" "Crop" "Tree" "Fallow" "Vine" "Garden")
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr

