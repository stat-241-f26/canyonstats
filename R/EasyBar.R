#' EasyBar creates a bar chart of the variables you provide 
#' 
#' EasyBar creates a bar chart of a categorical variable with two or more groups, and a quantitative variable, and can also be faceted by another variable. The function also provides text explanations of function inputs and functionality.
#'
#' @param data name of the data set to be used in the function
#' @param x categorical variable with two or more groups
#' @param y quantitative response variable
#' @param facet1 quantitative variable you would like to group by 
#' @param ... 
#'
#' @returns a bar plot which displays 
#' @export
#'
#' @examples EasyBar(pop_count, Species, Number_of_Fish, Location)
#'
EasyBar <- function(dataset.name, x, y, facet1, ...) {
  cat("This function creates a barchart. It expects a categorical variable for the x input, and a", 
      "numeric input for the y. The input for\n", 
      "facet1\n", 
      "will separate the graph by the variable you input. For example, if you were to create",
      "a barchart using the following code, it would generate two graphs with identical X", 
      "and Y axis, but separated by location\n", 
      "EasyBarchart(pop_count, Species, Number_of_Fish, Location)\n",
      "Try running the code for an example!", sep = "\n")
  
  x_class <- dataset.name |>
    dplyr::pull({{x}})
  if(!is.character(x_class)&&!is.factor(x_class)) {
    stop('The variable you have provided is not categorical (aka a character or factor) please provide a categorical variable!')
  }
  
  
  y_class <- dataset.name |>
    dplyr::pull({{y}})
  if(!is.numeric(y_class)) {
    stop('The variable you have provided is not numeric, please provide a numeric variable')
  }
  
  ggplot2::ggplot(data = dataset.name, mapping = ggplot2::aes(x = {{x}}, y = {{y}}, fill = {{x}})) +
    ggplot2::geom_col() + 
    ggplot2::facet_wrap(ggplot2::vars({{facet1}})) + 
    ggplot2::theme_bw() + 
    ggplot2::scale_fill_manual(values = c("darkolivegreen4", "#DB7093"))
}



