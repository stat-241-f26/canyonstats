#' Title
#'
#' @returns
#' @export
#'
#' @examples
EasyScatterplot <- function (data, x, y) {
  cat("plotting...blah blah blah")
  cat("more explaination...")
    
    ggplot(data = data, mapping = aes(x = {{ x }}, y = {{ y }})) +
      geom_point()}


EasyScatterplot()
