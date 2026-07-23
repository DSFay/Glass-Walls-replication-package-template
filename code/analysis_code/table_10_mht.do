****** REPLICATION TABLE 10: Impact of Skills Training, Multiple Hypothesis Testing

use "${dataDir}/impact_data/impact_data.dta", clear

* Family of outcomes tested jointly; rwolf returns family-wise adjusted p-values.
* The paper reports several correction variants; rwolf covers the Romano-Wolf
* free step-down, alongside Bonferroni, Holm, and Benjamini-Hochberg computed
* from the unadjusted p-values.
local outcomes income employed hours savings autonomy_index

rwolf `outcomes', indepvar(treated) controls($CONTROLS) ///
    cluster(cluster_code_new) reps(1000) seed(20260723)

* rwolf posts adjusted p-values to e(); a matrix program lays them beside the
* naive p-values for the exhibit.
matrix_a iv_main, covars(treated)
