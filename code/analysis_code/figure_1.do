****** REPLICATION FIGURE 1: Effect of Distance on Take-Up

use "${dataDir}/analysis_data/prepped_data.dta", clear

* Binned mean take-up against travel distance to the nearest training center
binscatter enroll dist_km, controls($CONTROLS) linetype(qfit) ///
    xtitle("Travel distance to center (km)") ytitle("Enrollment rate")

graph export "${gphDir}/figure_1_distance_takeup.png", replace width(1600)
