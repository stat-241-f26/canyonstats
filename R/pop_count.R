

## min viable products

#histograms of fish counts faceted by species and study location
ggplot2::ggplot(data = pop_count, mapping = ggplot2::aes(x = `Number of Fish`)) +
  ggplot2::geom_histogram(bins = 30) + 
  ggplot2::facet_wrap(ggplot2::vars(Location, Species)) + 
  ggplot2::theme_bw()

#bar chart of total counts by species and location
ggplot2::ggplot(data = pop_count, mapping = ggplot2::aes(x = `Location`, y = `Number of Fish`, fill = `Location`)) +
  ggplot2::geom_col() + 
  ggplot2::facet_wrap(ggplot2::vars(Species)) + 
  ggplot2::theme_bw() + 
  ggplot2::ylab("Total Number of Fish") + 
  ggplot2::xlab("Study Location") + 
  ggplot2::scale_fill_manual(values = c("darkolivegreen4", "#DB7093"))

#scatter plot



histogram <- function(data, x, ...){
  
  ggplot2::ggplot(data = data, mapping = ggplot2::aes(x = {{ x }})) +
    ggplot2::geom_histogram()
}
histogram(pop_count, `Number of Fish`)

histogram(pop_count, Number_of_Fish)
