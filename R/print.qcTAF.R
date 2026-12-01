#' Print Validation Results
#'
#' Print results from \code{\link{qc.validate}}.
#'
#' @param x result from \code{\link{qc.validate}}.
#' @param \dots ignored.
#'
#' @return \code{x}, invisibly.
#'
#' @seealso
#' \code{\link{qc.validate}} runs the checks.
#'
#' \code{\link{qcTAF-package}} gives an overview of the package.
#'
#' @export

print.qcTAF <- function(x, ...)
{
  analysis <- attr(x, "analysis")
  profile <- attr(x, "profile")
  if(!is.null(analysis))
    cat("QC validation of '", analysis, "' (profile: ", profile, ")\n\n",
        sep="")
  opt <- ifelse(x$level == "optional", " (optional)", "")
  cat(paste0(" ", format(toupper(x$status)), "  ", x$check, opt, "\n"),
      sep="")
  n <- table(factor(x$status, levels=c("pass", "warn", "fail", "skip")))
  cat("\npass: ", n[["pass"]], ", warn: ", n[["warn"]], ", fail: ",
      n[["fail"]], ", skip: ", n[["skip"]], "  ==>  ",
      if(qc.passed(x)) "PASSED" else "FAILED", "\n", sep="")
  invisible(x)
}
