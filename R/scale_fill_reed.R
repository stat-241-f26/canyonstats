reed_color <- function(...) {
  
  reed_colors <- c(
    `foggy leaves`     = "#646f46",
    `winter sky` = "#8ea4bf",
    `douglas fir` = "#503000",
    `orchard spring flowers` = "#6C59DE",
    `forest green`   = "#336A1C",
    `red autumn leaves` = "#AE485C",
    `orange autumn leaves`  = "#E87720",
    `autumn birch leaves` = "#CAA704", 
    `orchard grass` = "#788500")
  
  cols <- c(...)
  
  if (is.null(cols))
    return (reed_colors)
  
  reed_colors[cols]
}

reed_palette <- function(palette = "main", ...) {
  
  reed_palettes <- list(
    `main` = reed_color("foggy leaves", "winter sky", "douglas fir", "orchard spring flowers","forest green",  "red autumn leaves", "orange autumn leaves", "autumn birch leaves", "orchard grass"),
    
    `highlight` = reed_color("orchard spring flowers", "orchard grass")
  )
  
  reed_palettes[[palette]]
  
}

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
#' scale_fill_reed
#'
#' A color palette inspired by the Reed canyon that can be manually added for ggplot2 functions
#'
#' @param palette argument which determines whether the function will use all colors in the palette, or a subset of two colors. The two available color palettes are "main" (all colors), and "highlight" (only purple and green)
#'@param direction value which controls the order in which colors are mapped to
#'the data
#'
#' @returns a usable argument for addition to ggplots
#' @export
#'
#' @examples pop_count |>
#' ggplot2::ggplot(ggplot2::aes(x = Location, y = Number_of_Fish, fill = Location )) +
#' ggplot2::geom_col() +
#' scale_fill_reed(palette = "main", direction = 1) + 
#' ggplot2::labs(title = "The number of fish observed") +
#' ggplot2::theme_bw()
scale_fill_reed <- function(palette = "main", direction = 1, ...) {
  
  ggplot2::discrete_scale(
    "fill", "reed",
    palette_gen(palette, direction),
    ...
  )
}