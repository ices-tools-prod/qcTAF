library(qcTAF)

## Create a minimal TAF analysis in a temporary directory

make.analysis <- function(software=NULL, data.source="file")
{
  dir <- tempfile("analysis")
  dir.create(file.path(dir, "boot/initial/data"), recursive=TRUE)
  writeLines("a,b\n1,2", file.path(dir, "boot/initial/data/x.csv"))
  writeLines(c("@Misc{x.csv,",
               "  title  = {Example data},",
               paste0("  source = {", data.source, "},"),
               "}"),
             file.path(dir, "boot/DATA.bib"))
  if(!is.null(software))
    writeLines(software, file.path(dir, "boot/SOFTWARE.bib"))
  writeLines("library(TAF)", file.path(dir, "data.R"))
  dir
}

valid.software <- c("@Manual{TAF,",
                    "  title  = {TAF},",
                    "  source = {ices-tools-prod/TAF@0123456},",
                    "}")
invalid.software <- c("@Manual{TAF,",
                      "  title  = {TAF},",
                      "  source = {},",
                      "}")

status <- function(x, check) x$status[x$check == check]

## Profiles

pre <- qc.checks("pre-run")
post <- qc.checks("post-run")
stopifnot(!"qc.data.bib.processed" %in% pre$check)
stopifnot("qc.data.bib.processed" %in% post$check)
stopifnot(identical(post$check, names(qc(tempdir()))))
stopifnot(inherits(try(qc.checks("other"), silent=TRUE), "try-error"))

## No SOFTWARE.bib: warning, software checks skipped, validation passes

tmpanalysis <- make.analysis()
x <- qc.validate(tmpanalysis)
stopifnot(status(x, "qc.software.bib.exists") == "warn")
stopifnot(status(x, "qc.software.bib.valid") == "skip")
stopifnot(status(x, "qc.software.declared") == "skip")
stopifnot(status(x, "qc.all.scripts.exist") == "warn")
stopifnot(qc.passed(x))

## Valid SOFTWARE.bib: software checks run and pass

x <- qc.validate(make.analysis(software=valid.software))
stopifnot(status(x, "qc.software.bib.exists") == "pass")
stopifnot(status(x, "qc.software.bib.valid") == "pass")
stopifnot(qc.passed(x))

## Invalid SOFTWARE.bib: required failure

x <- qc.validate(make.analysis(software=invalid.software))
stopifnot(status(x, "qc.software.bib.valid") == "fail")
stopifnot(!qc.passed(x))

## Invalid DATA.bib: required failure

x <- qc.validate(make.analysis(data.source=""))
stopifnot(status(x, "qc.data.bib.valid") == "fail")
stopifnot(!qc.passed(x))

## Post-run before taf.boot: unprocessed DATA.bib is a failure

x <- qc.validate(make.analysis(), profile="post-run")
stopifnot(status(x, "qc.data.bib.processed") == "fail")
stopifnot(status(x, "qc.software.bib.processed") == "skip")
stopifnot(!qc.passed(x))

## Optional argument turns a failure into a warning

x <- qc.validate(make.analysis(), profile="post-run",
                 optional="qc.data.bib.processed")
stopifnot(status(x, "qc.data.bib.processed") == "warn")
stopifnot(qc.passed(x))
stopifnot(inherits(try(qc.validate(make.analysis(), optional="nonsense"),
                       silent=TRUE), "try-error"))

## Missing directory: required failure

x <- qc.validate(file.path(tempdir(), "does-not-exist"))
stopifnot(status(x, "dir.exists") == "fail")
stopifnot(!qc.passed(x))

## Summary and Markdown

x <- qc.validate(make.analysis())
s <- qc.summary(x)
stopifnot(identical(names(s), c("passed_checks", "warning_checks",
                                "failed_checks", "skipped_checks", "passed")))
stopifnot("qc.software.bib.exists" %in% s$warning_checks)
stopifnot(s$passed)
md <- qc.markdown(x)
stopifnot(length(md) == nrow(x) + 2)
print(x)
