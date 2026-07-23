* matrix_a.do
* Reorients stored estimation results into publication layout: outcomes down the
* rows, covariates across the columns. Pass the eststo names in estimation order.
capture program drop matrix_a
program define matrix_a
    syntax namelist [, COVARS(string)]
    tempname M
    local nrow : word count `namelist'
    local ncol : word count `covars'
    matrix `M' = J(`nrow', `ncol', .)
    local i = 1
    foreach est of local namelist {
        estimates restore `est'
        local j = 1
        foreach c of local covars {
            matrix `M'[`i', `j'] = _b[`c']
            local ++j
        }
        local ++i
    }
    matrix rownames `M' = `namelist'
    matrix colnames `M' = `covars'
    matrix list `M'
end
