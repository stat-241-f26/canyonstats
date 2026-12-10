#' Scale for manually adding fill colors to ggplot
#'
#' @param palette a named list of hex codes that is grouped into all colors in 
#' the palette, which is named "main", or a subset of 2 colors from the orchard,
#' which is named "highlight"
#'@param direction value which controls the order in which colors are mapped to
#'the data
#'
#' @returns
#' @export
#'
#' @examples
scale_fill_reed <- function(palette = "main", direction = 1, ...) {
  
  ggplot2::discrete_scale(
    "fill", "reed",
    palette_gen(palette, direction),
    ...
  )
}