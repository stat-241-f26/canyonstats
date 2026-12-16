#' Dataset of mark recapture study to estimate populations of stickleback in Reed Lake
#'
#' Includes 18 observations for small fish populations in the Reed College Canyon Lake, 
#' including the number of fish captured per location, the 
#' number of fish marked, and the number of fish recaptured. This data would be best used
#' to estimate the total population of fish using the EasyPopEstimate() function. 
#'
#' @format A tibble with 18 rows and 4 variables:
#' \describe{
#'   \item{marked}{The number of fish that were marked via a noninvasive fin clip}
#'   \item{captured}{the total number of fish captured during the second capture period}
#'   \item{marked}{the number of fish captured which were shown to marked with the fin clip}
#'   \item{site}{denotes a specific location around the lake or pond.}
#'  
#' }
#' @source {Reed College Biology Department. Data collected Annually by Biology 101 course.}
"pop_count"
