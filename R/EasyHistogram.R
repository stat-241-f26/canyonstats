#' Title EasyHistogram
#'
#' @param data name of the dataset used in the function
#' @param x quantitative variable you would like to see the distribution of 
#' @param facet_by1 categorical variable you would like to group by
#' @param facet_by2 second categorical variable you would like to group by 
#' @param ... 
#'
#' @returns faceted histogram
#' @export
#'
#' @examples
#' EasyHistogram(pop_count, Number_of_Fish, Location, Species)
EasyHistogram <- function(data, x, facet_by1, facet_by2,...){
  
  ggplot2::ggplot(data = data, mapping = ggplot2::aes(x = {{ x }})) +
    ggplot2::geom_histogram() + 
    ggplot2::facet_wrap(ggplot2::vars({{facet_by1}}, {{facet_by2}})) + 
    ggplot2::theme_bw()
  
}
