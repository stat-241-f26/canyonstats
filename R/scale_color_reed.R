#' Scale for manually adding outline colors to ggplot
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
palette_gen <- function(palette = "main", direction = 1) {
  
  function(n) {
    
    if (n > length(reed_palette(palette)))
      warning("Not enough colors in this palette!")
    
    else {
      
      all_colors <- reed_palette(palette)
      
      all_colors <- unname(unlist(all_colors))
      
      all_colors <- if (direction >= 0) all_colors else rev(all_colors)
      
      color_list <- all_colors[1:n]
      
    }
  }
}
#' Scale for manually adding outline colors to ggplot
#'
#' @param palette a named list of hex codes that is grouped into all colors in 
#' the palette, which is named "main", or a subset of 2 colors from the orchard,
#' which is named "highlight"
#'@param direction value which controls the order in which colors are mapped to
#'the data
#'
#' @returns
#' @details this function was adapted from code by Megan Hall(https://meghan.rbind.io/blog/2022-10-11-creating-custom-color-palettes-with-ggplot2/)
#' @export
#'
#' @examples
scale_colour_reed <- function(palette = "main", direction = 1, ...) {
  
  ggplot2::discrete_scale(
    aesthetics = "colour", 
    palette = palette_gen(palette, direction),
    ...
  )
}
#' @rdname scale_colour_reed
#' @export 
scale_color_reed <- scale_colour_reed

