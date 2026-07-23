********************************************************************************
* PROJECT :  Stata Replication Package Template (modeled on Glass Walls, JPE)
* PURPOSE :  Set globals and paths, source the program library, run every
*            exhibit so that all tables and figures regenerate from raw code.
* AUTHOR  :  Faelynn Carroll
********************************************************************************

clear all
pause off
set more off
set maxvar 30000

*** Set the project root once. Everything else is relative to it.
global user `c(username)'
global root "/Users/${user}/Desktop/replication-package-template"

global dataDir     "${root}/data"
global codeDir     "${root}/code"
global programDir  "${codeDir}/programs"
global matrixDir   "${programDir}/0_matrix_programs"
global outDir      "${root}/tables_figures"
global texDir      "${outDir}/tex"
global gphDir      "${outDir}/gph"

*** Load the program library (esttab wrappers, matrix reorientation, helpers)
qui include "${programDir}/all_programs.do"

*** Dependencies (uncomment on first run)
// ssc install estout, replace
// ssc install ivreg2, replace
// ssc install ranktest, replace
// ssc install rwolf, replace
// ssc install coefplot, replace

********************************************************************************
* Data-integrity checks run BEFORE any analysis and stop on failure
********************************************************************************
do "${codeDir}/tests/check_data_integrity.do"

********************************************************************************
* Main tables
********************************************************************************
// *** Table 1: Effect of village-based training on take-up
do "${codeDir}/analysis_code/table_1.do"
// *** Table 7: Total take-up in village, instrumental-variables estimates
do "${codeDir}/analysis_code/table_7_iv.do"
// *** Table 10: Impact of skills training, multiple-hypothesis-testing adjusted
do "${codeDir}/analysis_code/table_10_mht.do"

********************************************************************************
* Main figures
********************************************************************************
// *** Figure 1: Effect of distance on take-up
do "${codeDir}/analysis_code/figure_1.do"

di as result "All exhibits rebuilt. See tables_figures/tex and tables_figures/gph."
