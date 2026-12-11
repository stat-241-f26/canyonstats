#' Title
#'
#' @returns
#' @export
#'
#' @examples
#' 
#' 
EasyStandardDeviation <- function (data, categorical.var, numeric.var, na.rm) {
  cat("Need help? You can run the code:\n",
      "HowToStandardDeviation()\n",
      "Running this will give you more information on how to use this code, and a brief guide to what standard deviation is, and how it works!", sep = "\n")
  
  cat_col <- data|>
    dplyr::pull({{ categorical.var }})
  stopifnot(is.factor(cat_col) || is.character(cat_col)) 
  
  num_col <- data|>
    dplyr::pull({{ numeric.var }})|>
    is.numeric() 
  stopifnot(num_col)
  
  data|>
    dplyr::group_by({{categorical.var}})|>
    dplyr::summarize(sd = sd({{numeric.var}}, na.rm = na.rm))
}

EasyStandardDeviation(pop_count, Location, Number_of_Fish, TRUE) 
#ok yay it works, example above^ 
#this prints in the console now but will print a nice little thing if used in quarto :)

