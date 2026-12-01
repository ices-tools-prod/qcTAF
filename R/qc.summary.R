#' Validation Summary
#'
#' Summarize validation results as a list, suitable for writing to JSON.
#'
#' @param x result from \code{\link{qc.validate}}.
#'
#' @return
#' List with elements \code{passed_checks}, \code{warning_checks},
#' \code{failed_checks}, \code{skipped_checks} (character vectors of check
#' names), and \code{passed} (logical, see \code{\link{qc.passed}}).
#'
#' @seealso
#' \code{\link{qc.validate}} runs the checks.
#'
#' \code{\link{qc.markdown}} summarizes the results as a Markdown table.
#'
#' \code{\link{qcTAF-package}} gives an overview of the package.
#'
#' @examples
#' \dontrun{
#' x <- qc.validate("rjm-347d")
#' jsonlite::write_json(qc.summary(x), "qc.json", auto_unbox=TRUE)
#' }
#'
#' @export

qc.summary <- function(x)
{
  list(passed_checks=x$check[x$status == "pass"],
       warning_checks=x$check[x$status == "warn"],
       failed_checks=x$check[x$status == "fail"],
       skipped_checks=x$check[x$status == "skip"],
       passed=qc.passed(x))
}
