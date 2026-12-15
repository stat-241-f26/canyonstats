#' EasyBar
#'
#' @param data name of the dataset used in the function
#' @param x categorical variable with two or more groups
#' @param y quantitative response variable
#' @param facet1 quantitative variable you would like to group by 
#' @param ... 
#'
#' @returns a bar plot which displays 
#' @export
#'
#' @examples EasyBarchart(pop_count, Species, Number_of_Fish, Location)
EasyBarchart <- function(data, x, y, facet1, ...) {
  ggplot2::ggplot(data = data, mapping = ggplot2::aes(x = {{x}}, y = {{y}}, fill = {{x}})) +
    ggplot2::geom_col() + 
    ggplot2::facet_wrap(ggplot2::vars({{facet1}})) + 
    ggplot2::theme_bw() + 
    ggplot2::scale_fill_manual(values = c("darkolivegreen4", "#DB7093"))
}



