library(qcTAF)

## Check a single line of code, written to data.R in a temporary directory

relative <- function(line, file="data.R")
{
  dir <- tempfile("analysis")
  dir.create(dirname(file.path(dir, file)), recursive=TRUE)
  writeLines(line, file.path(dir, file), useBytes=TRUE)
  qc.only.relative.paths(dir)
}

## URLs are not absolute paths

stopifnot(relative('download.file("https://ices.dk/x.csv", "x.csv")'))
stopifnot(relative("url <- 'https://ices.dk/x.csv'"))
stopifnot(relative('u <- paste0("https://ices.dk/", file)'))
stopifnot(relative('download.file("ftp://ftp.ices.dk/x.zip", "x.zip")'))
stopifnot(relative('repos=c(FLR="https://flr.r-universe.dev")'))
stopifnot(relative("See <https://ices.dk> for details.", "report.Rmd"))
stopifnot(relative("See [ICES](https://ices.dk).", "report.Rmd"))
stopifnot(relative("\\url{https://ices.dk}", "report.Rnw"))
stopifnot(relative("See https://ices.dk"))
stopifnot(relative("https://ices.dk"))

## Absolute paths

stopifnot(!relative('setwd("C:/work")'))
stopifnot(!relative('setwd("C:\\\\work")'))
stopifnot(!relative('load("~/x.RData")'))
stopifnot(!relative('read.csv("/home/me/x.csv")'))
stopifnot(!relative('read.csv("file:///C:/data/x.csv")'))

## Absolute path on the same line as a URL

stopifnot(!relative('setwd("C:/work") # see https://ices.dk'))
stopifnot(!relative('read.csv("/home/me/x.csv") # (http://ices.dk)'))

## Comment lines are ignored

stopifnot(relative('# setwd("C:/work")'))
stopifnot(relative('% \\input{C:/work/x.tex}', "report.Rnw"))

## README files are ignored

stopifnot(relative('install.packages("C:/work/TAF.zip")', "README.Rmd"))
stopifnot(!relative('install.packages("C:/work/TAF.zip")', "report.Rmd"))

## Non-UTF-8 text does not cause an error

stopifnot(relative("# \xe6\xf8\xe5 https://ices.dk"))
stopifnot(relative('x <- "\xe6\xf8\xe5" # https://ices.dk'))
stopifnot(!relative('x <- "\xe6\xf8\xe5"; setwd("C:/work")'))

## Scripts in subfolders are checked

stopifnot(!relative('setwd("C:/work")', "boot/sam_data.R"))
stopifnot(!relative('setwd("C:/work")', "utilities/plot.R"))
stopifnot(!relative('setwd("C:/work")', "bootstrap/x.R"))
stopifnot(relative('download.file("https://ices.dk/x.csv", "x.csv")',
                   "boot/sam_data.R"))

## Folders containing data, software, or results are not checked

for(f in c("boot/initial/data/x.R", "boot/data/x.R", "boot/software/x.R",
           "boot/library/x.R", "data/x.R", "model/x.R", "method/x.R",
           "output/x.R", "report/x.Rmd", "renv/activate.R"))
  stopifnot(relative('setwd("C:/work")', f))

## Older analyses with a bootstrap folder

stopifnot(relative('setwd("C:/work")', "bootstrap/data/x.R"))

## README files in subfolders are not checked

stopifnot(relative('setwd("C:/work")', "boot/README.Rmd"))
