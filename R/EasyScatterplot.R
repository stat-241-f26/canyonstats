#' Create a scatterplot of data 
#' 
#' This function allows users to create a scatterplot of 
#' @param dataset.name should be the name of the dataset you will be using
#' @param x expects a quantitative variable 
#' @param y expects a quantitative variable
#' @param color.by expects a categorical variable 
#' @returns a scatter plot of the data with points colored by a categorical variable
#' @export
#'
#' @examples
#' EasyScatterplot(Goose_data, longitude, latitude, species_guess)


EasyScatterplot <- function (dataset.name, x, y, color.by) {
  
  cat("This function creates a scatterplot. It expects numeric variables for the x and y inputs.\n",
      "You can color the points by another categorical variable as well, if it would add clarity to your graph.\n", 
      "You can run the following code for an example graph:\n",
      "EasyScatterplot(Goose_data, longitude, latitude, species_guess)\n",
      "Try running the code for an example!", sep = "\n")
 
  
 
    ggplot2::ggplot(data = dataset.name, mapping = ggplot2::aes(x = {{ x }}, y = {{ y }}, color = {{color.by}})) +
      ggplot2::geom_point()
      
    }



