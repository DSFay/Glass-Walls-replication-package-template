* compiletex.do
* Combines a table input fragment, its notes, and shared styling into a
* standalone PDF exhibit. Called at the end of a build, or on demand.
capture program drop compiletex
program define compiletex
    syntax namelist(name=fname)
    * Placeholder: shell out to a LaTeX engine that \input{}s the fragment.
    di as text "Would compile ${texDir}/input/`fname'_input.tex to PDF."
end
