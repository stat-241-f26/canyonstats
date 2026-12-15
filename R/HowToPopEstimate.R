#' HowToPopEstimate
#' 
#' This function provides a text explanation for how to use the function EasyPopEstimate(), and explains the equations used in that function.
#'
#' @returns an explaination of the function EasyPopEstimate(). This function has no inputs. 
#' @export
#'
#' @examples HowToPopEstimate()
HowToPopEstimate <- function()  {
  cat("EasyPopEstimate() Calculates the total populations based off a mark recapture study", 
      "The function expects all variables (marked, captured, and recaptured) to be numeric variables.", 
      "It expects the name of your dataset for dataset.name\n", 
      "EasyPopEstimate uses the equation mark*capture/recapture\n", 
      "See the example code below:\n", 
      "EasyPopEstimate(marked = Marked, captured = Captured, recaptured = Recaptured, dataset.name = mark_recap", sep = "\n")
}
  

