#' Only Relative Paths
#'
#' Check if scripts (\verb{*.R}, \verb{*.Rmd}, \verb{Rnw}, \verb{*.qmd}) use
#' only relative paths.
#'
#' @details
#' Scripts are checked in the main analysis folder and its subfolders, such
#' as \verb{boot}, except folders containing data, software, or results:
#' \verb{boot/initial}, \verb{boot/data}, \verb{boot/software},
#' \verb{boot/library}, \verb{data}, \verb{model}, \verb{method},
#' \verb{output}, \verb{report}, and \verb{renv}.
#'
#' URLs such as \verb{https://} and \verb{ftp://} are ignored, but
#' \verb{file://} URLs are checked, since they can point to absolute paths.
#' Lines starting with \verb{#} or \verb{\%} are ignored, as are
#' \verb{README} files.
#'
#' @param analysis directory containing a TAF analysis.
#'
#' @return \code{TRUE} if test succeeds, otherwise \code{FALSE}.
#'
#' @seealso
#' \code{\link{qc}} runs all \code{qc.*} tests.
#'
#' \code{\link{qcTAF-package}} gives an overview of the package.
#'
#' @examples
#' \dontrun{
#' qc.only.relative.paths("rjm-347d")
#' }
#'
#' @importFrom TAF boot.dir
#'
#' @export

qc.only.relative.paths <- function(analysis=".")
{
  # 1  Preamble
  if(!dir.exists(analysis))
    return(FALSE)
  owd <- setwd(analysis)
  on.exit(setwd(owd))
  files <- dir(pattern="\\.(R|Rmd|Rnw|r|rmd|rnw|qmd)$", recursive=TRUE)
  files <- grep("(^|/)README\\.[^/]*$", files, ignore.case=TRUE, invert=TRUE,
                value=TRUE)
  skip <- paste0("^(", boot.dir(), "/(initial|data|software|library)|",
                 "data|model|method|output|report|renv)/")
  files <- grep(skip, files, invert=TRUE, value=TRUE)
  if(length(files) == 0)
    return(TRUE)

  # 2  Test
  code <- lapply(files, readLines, warn=FALSE)
  url <- "\\b(?!file:)[A-Za-z][A-Za-z0-9+.-]+://[^[:space:]\"'<>(){}]*"
  code <- lapply(code, gsub, pattern=url, replacement="", perl=TRUE,
                 useBytes=TRUE)
  pattern <- ":/|:\\\\|~/|/home/"  # absolute path
  absolute <- lapply(code, grep, pattern=pattern, value=TRUE,
                     useBytes=TRUE)
  absolute <- lapply(absolute, function(x)
    grep("^[[:space:]]*[#%]", x, invert=TRUE, value=TRUE,
         useBytes=TRUE))  # starts with # or %
  success <- length(unlist(absolute)) == 0

  # 3  Result
  success
}
