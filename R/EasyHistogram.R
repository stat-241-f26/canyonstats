#' EasyHistogram creates a histogram of the variables you provide. 
#' 
#' This function creates a histogram of a quantitative variable. It can also be faceted by other categorical variables. The function also provides text explanations of of the function inputs.
#'
#' @param dataset.name name of the data set used in the function
#' @param x quantitative variable you would like to see the distribution of 
#' @param facet_by1 categorical variable you would like to group by
#' @param facet_by2 second categorical variable you would like to group by 
#' @param ... 
#'
#' @returns faceted histogram
#'
#' @examples EasyHistogram(pop_count, Number_of_Fish, Location, Species)

EasyHistogram <- function(dataset.name, x, facet_by1, facet_by2,...){
  
  cat("This function creates a histogram. It expects a numeric variable for the x variable\n", 
      "facet_by1 and facet_by2\n",
      "will seperate the graph by the variable you input. For example, if you were to create",
      "a histogram using the following code, it would generate two graphs with identical X", 
      "and Y axis, but separated by location, and also by species. This would create a", 
      "total of four graphs.\n", 
      "EasyBarchart(pop_count, Species, Number_of_Fish, Location, Species)\n",
      "Try running the code for an example!", sep = "\n")
  
  num_col <- dataset.name|>
    dplyr::pull({{ x }})|>
    is.numeric() 
  stopifnot(num_col)
  
  
  ggplot2::ggplot(data = dataset.name, mapping = ggplot2::aes(x = {{ x }})) +
    ggplot2::geom_histogram() + 
    ggplot2::facet_wrap(ggplot2::vars({{facet_by1}}, {{facet_by2}})) + 
    ggplot2::theme_bw()
  
}
