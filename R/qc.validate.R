#' Validate Analysis
#'
#' Run the quality checks in a validation profile, treating failed optional
#' checks as warnings rather than failures.
#'
#' @param analysis directory containing a TAF analysis.
#' @param profile validation profile: \code{"pre-run"} (before
#'        \code{taf.boot}) or \code{"post-run"} (after the analysis has been
#'        run).
#' @param optional names of additional checks to treat as optional.
#'
#' @details
#' Each check gets one of four statuses:
#' \tabular{ll}{
#'   \code{"pass"} \tab check passed\cr
#'   \code{"warn"} \tab optional check failed\cr
#'   \code{"fail"} \tab required check failed\cr
#'   \code{"skip"} \tab not run, because a check it requires did not pass
#' }
#'
#' See \code{\link{qc.checks}} for the checks in each profile.
#'
#' @return
#' Object of class \code{qcTAF}, a data frame with columns \code{check},
#' \code{level}, \code{status}, and \code{passed} (\code{NA} if skipped).
#'
#' @seealso
#' \code{\link{qc.checks}} lists the checks in a profile.
#'
#' \code{\link{qc.passed}}, \code{\link{qc.summary}}, and
#' \code{\link{qc.markdown}} summarize the results.
#'
#' \code{\link{qc}} runs all checks and returns a logical vector.
#'
#' \code{\link{qcTAF-package}} gives an overview of the package.
#'
#' @examples
#' \dontrun{
#' x <- qc.validate("rjm-347d")
#' x
#' qc.passed(x)
#' }
#'
#' @export

qc.validate <- function(analysis=".", profile="pre-run", optional=NULL)
{
  # 1  Preamble
  checks <- qc.checks(profile)
  unknown <- setdiff(optional, checks$check)
  if(length(unknown) > 0)
    stop("unknown check: ", paste(unknown, collapse=", "))
  checks$level[checks$check %in% optional] <- "optional"

  # 2  Test
  passed <- rep(NA, nrow(checks))
  names(passed) <- checks$check
  for(i in seq_len(nrow(checks)))
  {
    req <- checks$requires[i]
    if(!is.na(req) && !isTRUE(passed[req]))
      next  # skip
    passed[i] <- isTRUE(get(checks$check[i], mode="function")(analysis))
  }
  status <- ifelse(is.na(passed), "skip",
            ifelse(passed, "pass",
            ifelse(checks$level == "optional", "warn", "fail")))

  # 3  Result
  out <- data.frame(check=checks$check, level=checks$level, status=status,
                    passed=unname(passed), stringsAsFactors=FALSE)
  class(out) <- c("qcTAF", "data.frame")
  attr(out, "analysis") <- analysis
  attr(out, "profile") <- profile
  out
}
