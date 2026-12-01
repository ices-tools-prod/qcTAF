#' Quality Check Definitions
#'
#' List the quality checks that make up a validation profile, with the level
#' of each check (required or optional).
#'
#' @param profile validation profile: \code{"pre-run"} or \code{"post-run"}.
#'
#' @details
#' A required check that fails is a failure. An optional check that fails is a
#' warning and does not make the validation fail.
#'
#' A check with a \code{requires} entry is only run if the named check passed,
#' otherwise it is skipped. This is used for \verb{SOFTWARE.bib}: the file is
#' optional, but if it exists it must be valid and its software must be
#' declared.
#'
#' The \code{"pre-run"} profile checks an analysis before \code{taf.boot} has
#' been run. It leaves out \code{qc.data.bib.processed} and
#' \code{qc.software.bib.processed}, which can only pass after
#' \code{taf.boot}.
#'
#' The \code{"post-run"} profile checks an analysis after it has been run, and
#' requires the \verb{DATA.bib} and \verb{SOFTWARE.bib} entries to have been
#' processed.
#'
#' In both profiles, \code{qc.software.bib.exists} and
#' \code{qc.all.scripts.exist} are optional.
#'
#' @return
#' Data frame with columns \code{check} (function name), \code{level}
#' (\code{"required"} or \code{"optional"}), and \code{requires} (check that
#' must pass for this check to run, or \code{NA}).
#'
#' @seealso
#' \code{\link{qc.validate}} runs the checks in a profile.
#'
#' \code{\link{qcTAF-package}} gives an overview of the package.
#'
#' @examples
#' qc.checks()
#' qc.checks("post-run")
#'
#' @export

qc.checks <- function(profile="pre-run")
{
  # 1  Preamble
  profile <- match.arg(profile, c("pre-run", "post-run"))
  R <- "required"
  O <- "optional"
  sw <- "qc.software.bib.exists"

  # 2  Define checks
  checks <- data.frame(
    check=c("dir.exists",                 "qc.boot.exists",
            "qc.data.bib.exists",         "qc.data.bib.valid",
            "qc.data.bib.processed",      "qc.data.declared",
            "qc.software.bib.exists",     "qc.software.bib.valid",
            "qc.software.bib.processed",  "qc.software.declared",
            "qc.initial.data",            "qc.any.scripts.exist",
            "qc.all.scripts.exist",       "qc.only.relative.paths"),
    level=c(R, R,
            R, R,
            R, R,
            O, R,
            R, R,
            R, R,
            O, R),
    requires=c(NA, NA,
               NA, NA,
               NA, NA,
               NA, sw,
               sw, sw,
               NA, NA,
               NA, NA),
    stringsAsFactors=FALSE)

  # 3  Profile
  if(profile == "pre-run")
    checks <- checks[!checks$check %in% c("qc.data.bib.processed",
                                          "qc.software.bib.processed"),]
  rownames(checks) <- NULL

  # 4  Result
  checks
}
