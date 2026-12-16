#' EasyPopEstimate
#' 
#' This function uses the formula marked*captured/recaptured to estimate the population size based on total observations in each type of sample.  
#'
#' @param marked Name of column with number of organisms marked
#' @param captured Name of column with number of organisms captured
#' @param recaptured Name of column with number of organisms recaptured
#' @param dataset.name Name of dataset used
#' 
#' @details Note that this function can only be used with "wide" form data. You will need one column each for mark, capture, and recapture counts
#'
#' @returns Returns a numerical population estimate 
#' 
#' @export
#' @examples EasyPopEstimate(marked = Marked, captured = Captured, recaptured = Recaptured, dataset.name = mark_recap)
EasyPopEstimate <- function(marked, captured, recaptured, dataset.name) {
  cat("Confused about something? You can run the function\n",
      "HowToPopEstimate()\n", 
      "This function will print an explaination of how to use the code.",
      "\n", sep = " ")
  
  #determine if variables are of the correct class
  
  mark_class <- dataset.name |>
    dplyr::pull({{marked}})
  if(!is.numeric(mark_class)) {
    stop("The 'marked' variable you have provided is not numeric, please provide a numeric variable")
  }
  capture_class <- dataset.name |>
    dplyr::pull({{captured}})
  if(!is.numeric(capture_class)) {
    stop("The 'captured' variable you have provided is not numeric, please provide a numeric variable")
  }
  recapture_class <- dataset.name |>
    dplyr::pull({{recaptured}})
  if(!is.numeric(recapture_class)) {
    stop("The 'recaptured' variable you have provided is not numeric, please provide a numeric variable")
  }
  
  population_estimate <- base::sum({{mark_class}})*base::sum({{capture_class}})/base::sum({{recapture_class}})

  return(population_estimate)
} 


