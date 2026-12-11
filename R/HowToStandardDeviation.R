#' Title
#'
#' @returns
#' @export
#'
#' @examples
HowToStandardDeviation <- function() {
  cat("The standard deviation is......blah blah\n")
  cat("To use the function:\n", 
      "EasyStandardDeviation()\n", 
      "It is important to understand where to put each input.", 
      "Below is an example of where to put each input within the function:\n",
      "EasyStandardDeviation(data, categorical.var, numeric.var, na.rm)\n", 
      "Put the exact name of the dataframe where the function asks for 'data'",
      "You should put the name of a column of a categorical variable (for example species, location, color)", 
      "for 'categorical.var'\n", 
      "and the column name for a numeric variable (for example, temperature, size, weight) for 'numeric.var'.\n",
      "The input 'na.rm' is asking whether or not you would like to include or remove any 'NA' data from the calculation. You should put either 'TRUE' or 'FALSE' as the input here.", sep = "\n")
}

HowToStandardDeviation()

#this works, but we need an explaination, will do later. 

