<!-- README.md is generated from README.Rmd. Please edit that file. -->

![Project Status](https://www.repostatus.org/badges/latest/active.svg)
[![r-universe
name](https://ices-tools-prod.r-universe.dev/badges/:name)](https://ices-tools-prod.r-universe.dev)
[![version
number](https://ices-tools-prod.r-universe.dev/badges/qcTAF)](https://ices-tools-prod.r-universe.dev/qcTAF)
![branch version
number](https://img.shields.io/badge/branch_version-2026.05.23-blue)
[![License](https://img.shields.io/badge/license-GPL--3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0.en.html)

[<img align="right" alt="ICES Logo" width="17%" height="17%" src="https://ices.dk/_layouts/15/1033/images/icesimg/iceslogo.png">](https://ices.dk)

### qcTAF

qcTAF provides R functions to check whether an analysis meets the
[TAF](https://github.com/ices-tools-prod/TAF) complete criteria listed
[below](#taf-complete-criteria). The checks examine files and folders,
without running or modifying the analysis.

qcTAF is implemented as an [R](https://www.r-project.org) package and is
currently hosted on
[r-universe](https://ices-tools-prod.r-universe.dev).

### Installation

qcTAF can be installed from r-universe using the `install.packages`
command:

``` r
install.packages("qcTAF", repos = c("https://ices-tools-prod.r-universe.dev",
                                    "https://cloud.r-project.org"))
```

### Usage

For a summary of the package:

``` r
library(qcTAF)
?qcTAF
```

### Examples

``` r
library(qcTAF)
library(TAF)
```

#### An example analysis

To try out the checks, create a small TAF analysis with one initial data
file, declared in `DATA.bib`:

``` r
taf.skeleton("demo")
writeLines(c("year,catch", "2024,100"), "demo/boot/initial/data/catch.csv")
draft.data(data.files = "catch.csv", data.scripts = NULL, originator = "ICES",
           title = "Catch data", file = "demo/boot/DATA.bib")
```

#### Running all checks

`qc()` runs every check and returns `TRUE` or `FALSE` for each:

``` r
qc("demo")
#>                dir.exists            qc.boot.exists        qc.data.bib.exists 
#>                      TRUE                      TRUE                      TRUE 
#>         qc.data.bib.valid     qc.data.bib.processed          qc.data.declared 
#>                      TRUE                     FALSE                      TRUE 
#>    qc.software.bib.exists     qc.software.bib.valid qc.software.bib.processed 
#>                     FALSE                     FALSE                     FALSE 
#>      qc.software.declared           qc.initial.data      qc.any.scripts.exist 
#>                      TRUE                      TRUE                      TRUE 
#>      qc.all.scripts.exist    qc.only.relative.paths 
#>                      TRUE                      TRUE
```

Each check is also a function in its own right:

``` r
qc.data.bib.valid("demo")
#> [1] TRUE
qc.software.bib.exists("demo")
#> [1] FALSE
```

#### Required and optional checks

Not every check needs to pass. `qc.validate()` runs the checks in a
validation profile, where each check is either required or optional. A
failed required check is a failure, a failed optional check is a
warning, and a check is skipped if a check it depends on did not pass.

There are two profiles. Use `"pre-run"` to check an analysis before
`taf.boot()` has been run, and `"post-run"` to check it afterwards. To
see the checks in a profile:

``` r
qc.checks("pre-run")
#>                     check    level               requires
#> 1              dir.exists required                   <NA>
#> 2          qc.boot.exists required                   <NA>
#> 3      qc.data.bib.exists required                   <NA>
#> 4       qc.data.bib.valid required                   <NA>
#> 5        qc.data.declared required                   <NA>
#> 6  qc.software.bib.exists optional                   <NA>
#> 7   qc.software.bib.valid required qc.software.bib.exists
#> 8    qc.software.declared required qc.software.bib.exists
#> 9         qc.initial.data required                   <NA>
#> 10   qc.any.scripts.exist required                   <NA>
#> 11   qc.all.scripts.exist optional                   <NA>
#> 12 qc.only.relative.paths required                   <NA>
```

The example analysis passes the pre-run checks. It has no
`SOFTWARE.bib`, which is optional, so the other software checks are
skipped:

``` r
qc.validate("demo")
#> QC validation of 'demo' (profile: pre-run)
#> 
#>  PASS  dir.exists
#>  PASS  qc.boot.exists
#>  PASS  qc.data.bib.exists
#>  PASS  qc.data.bib.valid
#>  PASS  qc.data.declared
#>  WARN  qc.software.bib.exists (optional)
#>  SKIP  qc.software.bib.valid
#>  SKIP  qc.software.declared
#>  PASS  qc.initial.data
#>  PASS  qc.any.scripts.exist
#>  PASS  qc.all.scripts.exist (optional)
#>  PASS  qc.only.relative.paths
#> 
#> pass: 9, warn: 1, fail: 0, skip: 2  ==>  PASSED
```

Before `taf.boot()`, the post-run checks fail, because the data in
`DATA.bib` have not yet been processed:

``` r
qc.validate("demo", profile = "post-run")
#> QC validation of 'demo' (profile: post-run)
#> 
#>  PASS  dir.exists
#>  PASS  qc.boot.exists
#>  PASS  qc.data.bib.exists
#>  PASS  qc.data.bib.valid
#>  FAIL  qc.data.bib.processed
#>  PASS  qc.data.declared
#>  WARN  qc.software.bib.exists (optional)
#>  SKIP  qc.software.bib.valid
#>  SKIP  qc.software.bib.processed
#>  SKIP  qc.software.declared
#>  PASS  qc.initial.data
#>  PASS  qc.any.scripts.exist
#>  PASS  qc.all.scripts.exist (optional)
#>  PASS  qc.only.relative.paths
#> 
#> pass: 9, warn: 1, fail: 1, skip: 3  ==>  FAILED
```

After `taf.boot()`, they pass:

``` r
owd <- setwd("demo")
taf.boot()
setwd(owd)
```

``` r
qc.validate("demo", profile = "post-run")
#> QC validation of 'demo' (profile: post-run)
#> 
#>  PASS  dir.exists
#>  PASS  qc.boot.exists
#>  PASS  qc.data.bib.exists
#>  PASS  qc.data.bib.valid
#>  PASS  qc.data.bib.processed
#>  PASS  qc.data.declared
#>  WARN  qc.software.bib.exists (optional)
#>  SKIP  qc.software.bib.valid
#>  SKIP  qc.software.bib.processed
#>  SKIP  qc.software.declared
#>  PASS  qc.initial.data
#>  PASS  qc.any.scripts.exist
#>  PASS  qc.all.scripts.exist (optional)
#>  PASS  qc.only.relative.paths
#> 
#> pass: 10, warn: 1, fail: 0, skip: 3  ==>  PASSED
```

#### SOFTWARE.bib

A `SOFTWARE.bib` file is optional, but if it exists it must be valid.
Here the `source` field is empty:

``` r
writeLines(c("@Manual{TAF,",
             "  title  = {TAF},",
             "  source = {},",
             "}"),
           "demo/boot/SOFTWARE.bib")
qc.validate("demo")
#> QC validation of 'demo' (profile: pre-run)
#> 
#>  PASS  dir.exists
#>  PASS  qc.boot.exists
#>  PASS  qc.data.bib.exists
#>  PASS  qc.data.bib.valid
#>  PASS  qc.data.declared
#>  PASS  qc.software.bib.exists (optional)
#>  FAIL  qc.software.bib.valid
#>  PASS  qc.software.declared
#>  PASS  qc.initial.data
#>  PASS  qc.any.scripts.exist
#>  PASS  qc.all.scripts.exist (optional)
#>  PASS  qc.only.relative.paths
#> 
#> pass: 11, warn: 0, fail: 1, skip: 0  ==>  FAILED
```

#### Absolute paths

Scripts should use relative paths. An absolute path is detected by
`qc.only.relative.paths()`:

``` r
cat('catch <- read.csv("C:/Users/me/catch.csv")\n', file = "demo/data.R",
    append = TRUE)
qc.only.relative.paths("demo")
#> [1] FALSE
```

The `optional` argument turns any check into a warning, which can be
useful while an analysis is being developed:

``` r
x <- qc.validate("demo", optional = "qc.only.relative.paths")
qc.passed(x)
#> [1] TRUE
```

#### Reporting results

`qc.summary()` returns the results as a list, ready to write to JSON:

``` r
str(qc.summary(x))
#> List of 5
#>  $ passed_checks : chr [1:8] "dir.exists" "qc.boot.exists" "qc.data.bib.exists" "qc.data.bib.valid" ...
#>  $ warning_checks: chr [1:2] "qc.software.bib.exists" "qc.only.relative.paths"
#>  $ failed_checks : chr(0) 
#>  $ skipped_checks: chr [1:2] "qc.software.bib.valid" "qc.software.declared"
#>  $ passed        : logi TRUE
```

and `qc.markdown()` returns a Markdown table, for example for a GitHub
Actions step summary:

``` r
cat(qc.markdown(x), sep = "\n")
```

| Check                  | Status      |
|------------------------|-------------|
| dir.exists             | ✅ Pass     |
| qc.boot.exists         | ✅ Pass     |
| qc.data.bib.exists     | ✅ Pass     |
| qc.data.bib.valid      | ✅ Pass     |
| qc.data.declared       | ✅ Pass     |
| qc.software.bib.exists | ⚠️ Optional |
| qc.software.bib.valid  | ⏭️ Skipped  |
| qc.software.declared   | ⏭️ Skipped  |
| qc.initial.data        | ✅ Pass     |
| qc.any.scripts.exist   | ✅ Pass     |
| qc.all.scripts.exist   | ✅ Pass     |
| qc.only.relative.paths | ⚠️ Optional |

### TAF complete criteria

TAF complete analyses are characterized by the following criteria:

1.  The main analysis folder must contain a `boot` folder. For older
    analyses, this folder may be named `bootstrap`.

2.  The boot folder must contain a `DATA.bib` file, declaring the
    initial data used as a starting point in the analysis. The boot
    folder may also contain a `SOFTWARE.bib` file.

3.  After running the TAF function `taf.boot()`, data files must be
    present in the `boot/data` folder, corresponding to the declarations
    in the `DATA.bib` file. Similarly, after running `taf.boot()`,
    software files must be present in the `boot/software` folder if a
    `SOFTWARE.bib` file exists.

4.  If files exist both in `boot/initial/data` and the `boot/data`
    folder, then the file contents should be identical.

5.  Files and folders inside the `boot/data` folder must be declared in
    the `DATA.bib` file. Similarly, files and folders inside the
    `boot/software` folder must be declared in the `SOFTWARE.bib` file.

6.  The main analysis folder should contain TAF scripts named `data.R`,
    `model.R`, `output.R`, and `report.R`. These scripts may call other
    R scripts and/or dynamic reports with file extensions such as
    `*.qmd`, `*.Rmd`, or `*.Rnw`. For some analyses, the model script
    may be named `method.R`.

7.  R code should use relative paths rather than absolute paths.

8.  After running the TAF function `source.all()`, data files should be
    present in the `data` folder and output files should be present in
    the `output` folder. The `model` folder may contain intermediate
    results, and the `report` folder may contain final formatted
    results. For some analyses, the model folder may be named `method`.

9.  To make it easy for the scientific community to browse and review
    the main data and results from the analysis, the file formats CSV
    (`*.csv` for tables), PNG (`*.png` for raster images), and PDF
    (`*.pdf` for vector images) should be used. These file formats are
    easy to open on any computer and are also easy to view on GitHub.

The above criteria can be evaluated by examining files and folders
without running or modifying any part of the analysis. In contrast, the
following criteria (marked with \*) are best evaluated by running the
full analysis, which can take a long time to run and may require special
software or user authorization, and in some edge cases make irreversible
changes to files.

10.\* Regardless of which data and result files are stored online on
GitHub, it should be possible to clone the analysis to a local computer
and perform a full clean before rerunning the analysis successfully. A
full clean consists of running the TAF functions
`clean.boot(force=TRUE)` for the boot folder and `clean()` for the
folders produced by the TAF scripts. A successful rerun of the analysis
consists of running taf.boot() and source.all() without errors,
producing the same or similar results as the original analysis.

11.\* The TAF scripts (`data.R`, `model.R`, `output.R`, `report.R`)
should run sequentially, with each script starting by reading files from
a previous step and ending by writing out files.

12.\* The `data.R` script should create the data folder and write files
into that folder. Likewise, the `model.R`, `output.R`, and `report.R`
scripts should create and write into the corresponding folders.

The checks in qcTAF cover the following criteria:

| Criterion | Checks |
|----|----|
| 1 | `qc.boot.exists()` |
| 2 | `qc.data.bib.exists()`, `qc.data.bib.valid()`, `qc.software.bib.exists()`, `qc.software.bib.valid()` |
| 3 | `qc.data.bib.processed()`, `qc.software.bib.processed()` |
| 4 | `qc.initial.data()` |
| 5 | `qc.data.declared()`, `qc.software.declared()` |
| 6 | `qc.any.scripts.exist()`, `qc.all.scripts.exist()` |
| 7 | `qc.only.relative.paths()` |

### Development

qcTAF is developed openly on
[GitHub](https://github.com/ices-tools-prod/qcTAF).

Feel free to open an
[issue](https://github.com/ices-tools-prod/qcTAF/issues) there if you
encounter problems or have suggestions for future versions.

The current development version can be installed using:

``` r
library(remotes)
install_github("ices-tools-prod/qcTAF")
```
