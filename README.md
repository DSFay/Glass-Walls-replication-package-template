# Replication Package Template: Making econometric analysis reproducible 

A template for a fully reproducible, output-driven replication package,
modeled on the structure I helped build and document for **Glass Walls**
(*Journal of Political Economy*, 2026), a an academic study that provides the first 
causal estimates of the distance penalty for women traveling outside of their villages
to attend skills trainings (reffered to as the "Glass Wall"). This study is just one
product of a 13+ year, $3M+ randomized evaluation of skilling take-up among women
across 234 villages and 6,389 households in Punjab, Pakistan.

This repository is my own template. It reproduces the *architecture and
conventions* of that package, not its code or data. The archived Glass Walls
package (the real do-files and analysis data) lives on the Harvard Dataverse, 
alongside other replication packages for JPE:

> https://dataverse.harvard.edu/dataset.xhtml?persistentId=doi:10.7910/DVN/UICHET

Nothing here republishes that shared, multi-author code. This template exists so
I can show, on a repository that is entirely my own, how a top-journal
replication package is organized so that every table and figure regenerates from
a single master script.

## My role on the underlying package

Across two rounds of revisions at JPE, I provided research support. I built the gender analysis using World Bank and World
Values Survey mobility indicators, validated the spatial safety measures (straight-line and travel distance, settlement boundaries, and underpopulated travel paths), supported the multiple-hypothesis-testing strategy, and consolidated 34,000 lines of legacy code and 1 GB of experimental data, contributed by many research assistants over 13+ years, into a documented package that regenerates the project from start to finish, including all tables and figures in the paper.

## How the package is organized

The design is output-driven: one script exists per table or figure, a shared program library does the repetitive work, and a single master script runs it all.

```
.
├── code/
│   ├── analysis_code/
│   │   ├── 0_master_script.do   # sets globals and paths, sources the program
│   │   │                        #   library, then runs each exhibit in order
│   │   ├── table_1.do           # one do-file per paper exhibit: loads the
│   │   ├── table_7_iv.do        #   analysis data, runs the models, and writes
│   │   ├── table_10_mht.do      #   a LaTeX fragment to tables_figures/tex/input
│   │   └── figure_1.do
│   ├── programs/
│   │   ├── all_programs.do      # initializes every program in the folder
│   │   ├── texout.do            # builds table input and notes files via esttab
│   │   ├── compiletex.do        # compiles input + notes + styling to PDF
│   │   ├── make_summary_stats.do
│   │   └── 0_matrix_programs/
│   │       └── matrix_a.do      # reorients stored estimates so outcomes are in
│   │                            #   the rows and covariates are in the columns
│   └── tests/
│       └── check_data_integrity.do   # assert-based gate: keys, coding, N
├── data/
│   ├── analysis_data/           # prepped analysis data (git-ignored)
│   ├── impact_data/             # skills-impact data (git-ignored)
│   └── README.md                # data provenance and availability
└── tables_figures/
    ├── gph/                     # saved graphs
    └── tex/{input,notes}/       # LaTeX fragments compiled into final exhibits
```

### The replicable format

Two patterns make a package like this maintainable at the scale of 30+ tables:

1. A **program library** (`code/programs/`) holds every reusable routine, so a table script contains only the model and the exhibit-specific choices, never boilerplate. `all_programs.do` sources the whole library in one line.
2. The **matrix programs** (`0_matrix_programs/matrix_*.do`) take stored estimation results and transpose them into publication layout, with outcomes down the rows and covariates across the columns. That is what lets one script emit a clean multi-outcome table without hand-built column logic.

## How to run

Set the project root once at the top of `0_master_script.do`, then in Stata:

```stata
do "code/analysis_code/0_master_script.do"
```

The master script sets globals and paths, sources the program library, runs the data-integrity checks, then runs each exhibit. To regenerate a single table, run its do-file after the master script has defined the globals.

## Reproducibility principles

1. Raw and analysis data are read-only; every exhibit regenerates from code.
2. Paths and settings live only in the master script; no script hard-codes an absolute path.
3. `set seed` is fixed so any simulation-based step is deterministic.
4. Data-integrity assertions run before analysis and stop on failure.
5. Standard errors are clustered at the assignment level throughout.

## Software and dependencies

Stata 17 or later. User packages: estout (esttab and eststo), ivreg2 and ranktest (IV), rwolf or wyoung (multiple-hypothesis-testing adjustments), and coefplot (figures). Install with ssc install <name>.

## License

MIT, see LICENSE. All code in this template is my own.
