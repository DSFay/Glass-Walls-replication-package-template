* texout.do
* Wrapper that writes an esttab table fragment (input) and its notes file, so
* every exhibit uses one consistent style. Table scripts call: texout <name> ...
capture program drop texout
program define texout
    syntax namelist(name=fname) [, KEEP(string) MTITLES(string) TITLE(string)]
    esttab using "${texDir}/input/`fname'_input.tex", replace ///
        booktabs fragment nomtitles nonumbers ///
        keep(`keep') b(3) se(3) star(* 0.10 ** 0.05 *** 0.01) ///
        stats(ymean cont N, labels("Control mean" "Controls" "Observations"))
    file open n using "${texDir}/notes/`fname'_notes.tex", write replace
    file write n "Standard errors clustered at the assignment cluster level." _n
    file close n
end
