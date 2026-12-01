#' Validation Passed
#'
#' Check if a validation passed, meaning that no required check failed.
#'
#' @param x result from \code{\link{qc.validate}}.
#'
#' @return \code{TRUE} if no required check failed, otherwise \code{FALSE}.
#'
#' @seealso
#' \code{\link{qc.validate}} runs the checks.
#'
#' \code{\link{qcTAF-package}} gives an overview of the package.
#'
#' @examples
#' \dontrun{
#' x <- qc.validate("rjm-347d")
#' qc.passed(x)
#' }
#'
#' @export

qc.passed <- function(x)
{
  !any(x$status == "fail")
}
