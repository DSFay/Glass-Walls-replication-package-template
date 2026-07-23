****** REPLICATION TABLE 7: Total Take-Up in Village, IV Estimates

use "${dataDir}/analysis_data/prepped_data.dta", clear
estimates drop _all

* Instrument endogenous village take-up with random VBT assignment
qui ivreg2 enroll (village_takeup = vbt) d_scale $CONTROLS, ///
    cluster(cluster_code_new) first
eststo iv_main

texout table_7_iv_takeup, keep(village_takeup) title("Village Take-Up (IV)")
