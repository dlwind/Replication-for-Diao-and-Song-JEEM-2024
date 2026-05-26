set more off
graph drop _all
clear all

run "working_directory.do"


use weather_station.dta,replace


encode station, gen(station_id)


gen rr_count = 1 
replace rr_count = 0 if rr==.
gen tmean_count =1
replace tmean_count = 0 if tmean==.

* only stations that have recorded rr and tmean for all fire seaon
fcollapse (mean)tmean rr (first)lon lat station (sum)tmean_count rr_count,by ( month )

label variable tmean "Temperature (°C)" 
label variable rr "Precipitation (mm)"

label define label_mon 1 "Jan" 2 "Feb" 3 "Mar" 4  "Apr" 5 "May" 6 "Jun" 7 "Jul" 8 "Aug" 9 "Sep" 10 "Oct" 11 "Nov" 12 "Dec"

label values  month label_mon

twoway bar rr month, yaxis(1) ||  line tmean month, lwidth(thick) graphregion(color(white)) bgcolor(white)  yaxis(2) ylabel( 0(20)100, axis(1)) ylabel( 0(5)30, axis(2))  yscale(r(0 100) axis(1)) yscale(range(0 30) axis(2))  xtitle("") xlabel(1 "Jan" 2 "Feb" 3 "Mar" 4  "Apr" 5 "May" 6 "Jun" 7 "Jul" 8 "Aug" 9 "Sep" 10 "Oct" 11 "Nov" 12 "Dec") legend(pos(6) col(2))

graph export "figure/FB12.png", replace
