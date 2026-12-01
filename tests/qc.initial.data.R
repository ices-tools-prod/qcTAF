library(qcTAF)
library(TAF)

## Create an analysis with a file entry (x.csv) and a folder entry (sam_data),
## then run taf.boot() to copy them to boot/data

make.analysis <- function()
{
  dir <- tempfile("analysis")
  init <- file.path(dir, "boot/initial/data")
  dir.create(file.path(init, "sam_data"), recursive=TRUE)
  writeLines("a,b\n1,2", file.path(init, "x.csv"))
  writeLines("1 2 3", file.path(init, "sam_data/cn.dat"))
  writeLines("4 5 6", file.path(init, "sam_data/cw.dat"))
  writeLines(c("@Misc{x.csv,", "  source = {file},", "}", "",
               "@Misc{sam_data,", "  source = {folder},", "}"),
             file.path(dir, "boot/DATA.bib"))
  owd <- setwd(dir)
  on.exit(setwd(owd))
  taf.boot(quiet=TRUE)
  dir
}

## Identical files, including inside a folder entry

dir <- make.analysis()
stopifnot(file.exists(file.path(dir, "boot/data/sam_data/cn.dat")))
stopifnot(identical(qc.initial.data(dir), TRUE))

## Edited file inside a folder entry is detected

dir <- make.analysis()
writeLines("9 9 9", file.path(dir, "boot/data/sam_data/cn.dat"))
stopifnot(identical(qc.initial.data(dir), FALSE))

## Edited single-file entry is detected

dir <- make.analysis()
writeLines("a,b\n9,9", file.path(dir, "boot/data/x.csv"))
stopifnot(identical(qc.initial.data(dir), FALSE))

## Files in only one of initial/data and data are not compared

dir <- make.analysis()
writeLines("extra", file.path(dir, "boot/data/sam_data/extra.dat"))
writeLines("extra", file.path(dir, "boot/initial/data/notused.csv"))
stopifnot(identical(qc.initial.data(dir), TRUE))

## Before taf.boot(), there is nothing to compare

dir <- make.analysis()
unlink(file.path(dir, "boot/data"), recursive=TRUE)
stopifnot(identical(qc.initial.data(dir), TRUE))
