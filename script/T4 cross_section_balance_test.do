set more off
graph drop _all
clear all


run "working_directory.do"


use main.dta
drop if region_startyear == 0
gen crop_area_percent = Totalcultivatedagriculturalan /region_area*1000000


foreach v of varlist       Vinesgrapesandraisins  Fallowland  Cropsonarableland Areasundertreescompactplant Gardenarea1  {
	replace `v'=0 if `v'==. & f_year >=2011 & f_year<=2019
	gen ln`v' = ln(1+`v')
	}
global balance_variable1 "      Vinesgrapesandraisins  Fallowland  Cropsonarableland Areasundertreescompactplant Gardenarea1   "

global basic "past_5fire ycoord xcoord euro_DEMO_R_D3DENS euro_NAMA_10R_3GDP  euro_NAMA_10R_3EMPERS  "


replace year_start=9999 if year_start ==1



egen total_3fire = total(total) if f_year >2008 & f_year <2014, by(kallis_regionalunit_id)
replace total_3fire=ln(1+total_3fire)
egen past_5fire = max(total_3fire) , by(kallis_regionalunit_id)



gen total_machine = irrigation_system +sprayer +tractor+ sowing_machine +combine +other_machine



gen treated = (year_start!=9999)
replace treated = 2 if year_start == 9999 & start_by_2020 >0.5

replace year_start = 2020 if treated == 0



reg year_start total_machine   if f_year ==2013
test total_machine
estadd local p_value `=round(r(p),0.001)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
estadd local regionalunit "X"
estadd local year "X"
eststo a0


reg year_start total_machine Totalcultivatedagriculturalan   if f_year ==2013 & year_start !=9999
test total_machine Totalcultivatedagriculturalan
estadd local p_value `=round(r(p),0.001)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
estadd local regionalunit "X"
estadd local year "X"
eststo a00

reg year_start total_machine $balance_variable1   if f_year ==2013 & year_start !=9999
test total_machine $balance_variable1
estadd local p_value `=round(r(p),0.001)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
estadd local regionalunit "X"
estadd local year "X"
eststo a1


reg year_start total_machine $balance_variable1 $basic   if f_year ==2013 & year_start !=9999
test  total_machine $balance_variable1 $basic
estadd local p_value `=round(r(p),0.001)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
estadd local regionalunit "X"
estadd local year "X"
eststo a2


reg year_start total_machine  $basic   if f_year ==2013 & year_start !=9999
test  total_machine  $basic
estadd local p_value `=round(r(p),0.001)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
estadd local regionalunit "X"
estadd local year "X"
eststo a3


reg year_start past_5fire ycoord xcoord euro_DEMO_R_D3DENS euro_NAMA_10R_3GDP  euro_NAMA_10R_3EMPERS  $balance_variable1 $balance_variable if f_year ==2013 & year_start !=9999
test  $balance_variable1 $balance_variable euro_DEMO_R_D3DENS euro_NAMA_10R_3GDP  euro_NAMA_10R_3EMPERS past_5fire ycoord
estadd local p_value `=round(r(p),0.001)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
estadd local regionalunit "X"
estadd local year "X"
eststo a4


reg year_start past_5fire ycoord euro_DEMO_R_D3DENS euro_NAMA_10R_3GDP  euro_NAMA_10R_3EMPERS region_area if f_year ==2014 & year_start !=9999
test   euro_DEMO_R_D3DENS euro_NAMA_10R_3GDP  euro_NAMA_10R_3EMPERS  past_5fire ycoord
estadd local p_value `=round(r(p),0.001)'
estadd local r_square `=round(e(r2_a),0.01)'
estadd local obs `e(N)'
estadd local regionalunit "X"
estadd local year "X"
eststo a5


esttab  a00  a1 a3 a2,  star(* 0.10 ** 0.05 *** 0.01)  s(year regionalunit p_value r_square obs, label("Year FE" "Regional Unit FE" "Joint F-test" "Adj. R-squared" "Observations"))


#delimit ;
esttab  a00  a1 a3 a2 using "table/T4.rtf", replace
star(* 0.10 ** 0.05 *** 0.01)
cells(b(star fmt(%09.3g)) se(par fmt(%09.3g)))
keep($basic total_machine Totalcultivatedagriculturalan $balance_variable1)
coeflabels(
past_5fire "Log, Total Fires in Last Five Years"
total_3fire "Log Total Fires in Last Three Years"
ycoord "Latitude"
xcoord "Longitude"
euro_DEMO_R_D3DENS "Population Density"
euro_NAMA_10R_3EMPERS "Regional Employment"
euro_NAMA_10R_3GDP "Regional GDP"
euro_NAMA_10R_3POPGDP "GDP per capita"
Totalcultivatedagriculturalan "Agricultural Area"
Cropsonarableland "Crop Area"
Vinesgrapesandraisins "Vine Area"
Fallowland "Fallow Area"
Areasundertreescompactplant "Tree Area"
Gardenarea1 "Garden Area"
WheatDurumArea "Wheat Area"
BarleyArea "Barley Area"
Maizegrownalonearea "Maize Area"
CloversMultiannualArea "Clover Area"
irrigation_system "Irrigation System"
sprayer "Sprayer"
tractor "Tractor"
sowing_machine "Sowing Machine"
combine "Combine Harvester"
other_machine "Other Machinery"
total_machine "Total Machinery"
GrasscutforheyArea "Grass Area"
CottonirrigatedArea "Cotton Area"
)
s(p_value r_square obs,
label("P-value of F-test" "Adj. R-squared" "Observations"))
mgroups("Year of Land Registry", pattern(1 0 0 0))
mlabels(none)
collabels(none) nodepvars eqlabels(none) label noobs rtf;
#delimit cr
