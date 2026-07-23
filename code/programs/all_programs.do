* all_programs.do
* Sources every program in code/programs (and its subfolders) except itself,
* so a single include gives the analysis scripts the whole toolkit.

local files : dir "${programDir}" files "*.do"
local skip  "all_programs.do"
local files : list files - skip
foreach f in `files' {
    qui do "${programDir}/`f'"
}
* Matrix reorientation programs live one level down
local mfiles : dir "${matrixDir}" files "*.do"
foreach f in `mfiles' {
    qui do "${matrixDir}/`f'"
}
