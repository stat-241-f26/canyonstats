#' EasyStandardDeviation
#' 
#' This function allows the user to calculate the standard deviation of one or more groups. It provides text suggestions for other functions the user can run for clarity regarding input parameters and function functionality, as well as explanations of how to interpret the standard deviation. 
#' 
#' @param dataset.name must be the name of your dataset
#' @param categorical.var must be a categorical variable by which you would like to group your data
#' @param numeric.var must be a numeric variable which you would like to calculate the standard deviation of
#' @param na.rm expects either 'TRUE' or 'FALSE'
#'  
#' @returns standard deviation of one or more groups 
#' 
#'
#' @examples EasyStandardDeviation(pop_count, Location, Number_of_Fish, TRUE)
#' @export
EasyStandardDeviation <- function (dataset.name, categorical.var, numeric.var, na.rm) {
  cat("Need help? You can run the code:\n",
      "HowToStandardDeviation()\n",
      "Running this will give you more information on how to use this code, and a brief guide to what standard deviation is, and how it works!", sep = "\n")
  
  cat_col <- dataset.name|>
    dplyr::pull({{ categorical.var }})
  stopifnot(is.factor(cat_col) || is.character(cat_col)) 
  
  num_col <- dataset.name|>
    dplyr::pull({{ numeric.var }})
    stopifnot(is.numeric(num_col))
  
  dataset.name|>
    dplyr::group_by({{categorical.var}})|>
    dplyr::summarize(sd = sd({{numeric.var}}, na.rm = na.rm))
}

 

