#' Color palette using hex codes extracted from photos of Reed Canyon across the 
#' seasons
#'
#' @param palette a named list of hex codes that is grouped into all colors in 
#' the palette, which is named "main", or a subset of 2 colors from the orchard,
#' which is named "highlight"
#'
#' @returns a named list of colors and associated hex codes
#' @export
#'
#' @examples reed_palette("main")
reed_palette <- function(palette = "main", ...) {
  
  reed_palettes <- list(
    `main` = reed_color("foggy leaves", "winter sky", "douglas fir", "orchard spring flowers","forest green",  "red autumn leaves", "orange autumn leaves", "autumn birch leaves", "orchard grass"),
    
    `highlight` = reed_color("orchard spring flowers", "orchard grass")
  )
  
  reed_palettes[[palette]]
  
}


