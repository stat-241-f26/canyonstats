#' HowToStandardDeviation
#' 
#' This function provides a text explanation what the standard deviation is and how to interpret it. It also includes details about what the function expects in terms of inputs.
#' 
#' @returns an explanation of how to use the code provided, and what standard deviation means. There are no inputs for this function.
#' @export
#'
#' @examples HowToStandardDeviation() 
#' 
#' 
HowToStandardDeviation <- function() {
  cat("The standard deviation is a measure of how spread out data is. A high standard", 
      "deviation would indicate that values are spread out over a wide range, while a", 
      "low standard deviation would indicate that they are tightly clustered around the mean.", 
      "Standard deviation is important, because a single average value can hide information about", 
      "the underlying data.\n", 
      "To use the function:\n", 
      "EasyStandardDeviation()\n", 
      "It is important to understand where to put each input.", 
      "Below is an example of where to put each input within the function:\n",
      "EasyStandardDeviation(dataset.name, categorical.var, numeric.var, na.rm)\n", 
      "Put the exact name of the dataframe where the function asks for 'data'",
      "You should put the name of a column of a categorical variable (for example species, location, color)", 
      "for 'categorical.var'\n", 
      "and the column name for a numeric variable (for example, temperature, size, weight) for 'numeric.var'.\n",
      "The input 'na.rm' is asking whether or not you would like to include or remove any 'NA' data from the calculation. You should put either 'TRUE' or 'FALSE' as the input here.", sep = "\n")
}



