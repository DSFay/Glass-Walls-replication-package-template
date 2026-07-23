* make_summary_stats.do
* Builds the summary-statistics exhibit for the analysis and impact samples.
capture program drop make_summary_stats
program define make_summary_stats
    syntax varlist [if]
    estpost summarize `varlist' `if', detail
    esttab using "${texDir}/input/summary_stats_input.tex", replace ///
        cells("mean(fmt(2)) sd(fmt(2)) min max count") booktabs fragment nomtitle nonumber
end
