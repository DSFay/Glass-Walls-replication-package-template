* check_data_integrity.do
* Assert-based gate. If any assertion fails, Stata errors out and the master
* script stops before a broken input can reach a published exhibit.

use "${dataDir}/analysis_data/prepped_data.dta", clear

* Primary key is unique and non-missing
isid respondent_id
assert !missing(respondent_id)

* Treatment indicators are well formed
assert inlist(vbt, 0, 1)
assert inlist(control, 0, 1)

* Clustering variable is always present
assert !missing(cluster_code_new)

di as result "Data-integrity checks passed."
