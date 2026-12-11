#' Title
#'
#' @returns
#' @export
#'
#' @examples
#' 
#' 
EasyStandardDeviation <- function (data, categorical, numeric, na.rm) {
  cat("Need help? You can run the code:\n",
      "HowToStandardDeviation()\n",
      "Running this will give you more information on how to use this code, and a brief guide to what standard deviation is, and how it works!", sep = "\n")
  
  cat_col <- data|>
    dplyr::pull({{ categorical }})
  stopifnot(is.factor(cat_col) || is.character(cat_col)) 
  
  num_col <- data|>
    dplyr::pull({{ numeric }})|>
    is.numeric() 
  stopifnot(num_col)
  
  data|>
    dplyr::group_by({{categorical}})|>
    dplyr::summarize(sd = sd({{numeric}}, na.rm = na.rm))
}

EasyStandardDeviation(pop_count, Location, Number_of_Fish, TRUE)
