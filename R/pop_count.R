#' Dataset of fish populations in Reed Canyon
#'
#' Includes 36 observations for small fish populations in the Reed College Canyon Lake, 
#' including the number of fish captured per trap (Number_of_Fish), the 
#' location (lake or pond), and species (Stickleback or other).
#' This dataset was provided by the Reed college Biology department. 
#'
#' @format A tibble with 36 rows and 4 variables:
#' \describe{
#'   \item{Number_of_Fish}{The number of fish in a given site. It is somewhat unclear if each site had one trap, or multiple.}
#'   \item{species}{The fish was either identified as Stickleback (the species of interest) or another species}
#'   \item{Location}{denotes whether the trap was located in Reed Lake or Ritmantis pond}
#'   \item{site}{denotes a specific location around the lake or pond.}
#'  
#' }
#' @source {Reed College Biology Department. Data collected Annually by Biology 101 course.}
"pop_count"