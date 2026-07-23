****** REPLICATION TABLE 1: Effect of Village-Based Training (VBT) on Take-Up

use "${dataDir}/analysis_data/prepped_data.dta", clear

* Covariates entered as a global so the specification is documented in one place
global CONTROLS asset_index hh_income has_skills married infl_pca conf_pca

estimates drop _all

* Loop the four take-up outcomes: accept, submit, enroll, complete
local k = 1
foreach y in accept submit enroll complete {
    qui reg `y' vbt d_scale avg_within_15_scale $CONTROLS, ///
        vce(cluster cluster_code_new)
    estadd local cont "X"
    qui sum `y' if e(sample) == 1 & control == 1
    estadd scalar ymean = r(mean)
    eststo take_`k'
    local ++k
}

* Emit the LaTeX fragment through the shared wrapper
texout table_1_take_up_vbt, keep(vbt) title("Effect of VBT on Take-Up")
