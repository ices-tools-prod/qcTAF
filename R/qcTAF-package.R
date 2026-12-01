#' @name qcTAF-package
#'
#' @aliases qcTAF
#'
#' @title TAF Checks
#'
#' @description
#' Tools to check TAF analyses.
#'
#' @details
#' \emph{Quality control:}
#' \tabular{ll}{
#'   \code{\link{qc}}                      \tab run all quality checks\cr
#'   \code{\link{qc.boot.exists}}          \tab boot directory exists\cr
#'   \code{\link{qc.data.bib.exists}}      \tab \verb{DATA.bib} exists\cr
#'   \code{\link{qc.data.bib.valid}}       \tab \verb{DATA.bib} is valid\cr
#'   \code{\link{qc.data.bib.processed}}   \tab \verb{DATA.bib} processed\cr
#'   \code{\link{qc.data.declared}}        \tab data files are declared\cr
#'   \code{\link{qc.software.bib.exists}}  \tab \verb{SOFTWARE.bib} exists\cr
#'   \code{\link{qc.software.bib.valid}}   \tab \verb{SOFTWARE.bib} is valid\cr
#'   \code{\link{qc.software.bib.processed}}\tab\verb{SOFTWARE.bib} processed\cr
#'   \code{\link{qc.software.declared}}    \tab software files are declared\cr
#'   \code{\link{qc.initial.data}}         \tab initial data files\cr
#'   \code{\link{qc.only.relative.paths}}  \tab scripts use only relative
#'                                              paths\cr
#'   \code{\link{qc.any.scripts.exist}}    \tab any scripts exist\cr
#'   \code{\link{qc.all.scripts.exist}}    \tab all scripts exist
#' }
#'
#' \emph{Validation with required and optional checks:}
#' \tabular{ll}{
#'   \code{\link{qc.validate}}  \tab run checks in a validation profile\cr
#'   \code{\link{qc.checks}}    \tab list checks in a validation profile\cr
#'   \code{\link{qc.passed}}    \tab no required check failed\cr
#'   \code{\link{qc.summary}}   \tab summary list, e.g. for JSON\cr
#'   \code{\link{qc.markdown}}  \tab summary Markdown table
#' }
#'
#' @author Arni Magnusson and Colin Millar.

"_PACKAGE"
