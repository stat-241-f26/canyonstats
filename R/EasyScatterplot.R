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
      pull({{ x }}) |>
     stopifnot(is.numeric(x_class))
    message("uh oh")
      
        
    y_class <- data |>
      pull({{ y }}) |>
      stopifnot(is.numeric(y_class))
    message("uh oh")
    
    ggplot(data = data, mapping = aes(x = {{ x }}, y = {{ y }})) +
      geom_point()}


EasyScatterplot()
