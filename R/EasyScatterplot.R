#' Title
#'
#' @returns
#' @export
#'
#' @examples
EasyScatterplot <- function (data, x, y) {
  
  cat("plotting...blah blah blah")
  cat("more explaination...")
  
 x_class <- data |>
    dplyr::pull({{x}}) 
    if(!is.numeric(x)) {
      stop('Unfortunately this function only works for numeric input.\n',
           'You have provided an object of class: ', class(x)) }
    
    ggplot(data = data, mapping = aes(x = {{ x }}, y = {{ y }})) +
      geom_point()}


EasyScatterplot()
