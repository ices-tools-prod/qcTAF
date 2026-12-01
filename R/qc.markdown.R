#' Validation Markdown Table
#'
#' Format validation results as a Markdown table, for example to write to a
#' GitHub Actions step summary.
#'
#' @param x result from \code{\link{qc.validate}}.
#'
#' @return Character vector of Markdown lines.
#'
#' @seealso
#' \code{\link{qc.validate}} runs the checks.
#'
#' \code{\link{qc.summary}} summarizes the results as a list.
#'
#' \code{\link{qcTAF-package}} gives an overview of the package.
#'
#' @examples
#' \dontrun{
#' x <- qc.validate("rjm-347d")
#' writeLines(qc.markdown(x), Sys.getenv("GITHUB_STEP_SUMMARY"))
#' }
#'
#' @export

qc.markdown <- function(x)
{
  label <- c(pass="\u2705 Pass",
             warn="\u26A0\uFE0F Optional",
             fail="\u274C Fail",
             skip="\u23ED\uFE0F Skipped")
  c("| Check | Status |",
    "|---|---|",
    sprintf("| %s | %s |", x$check, label[x$status]))
}
