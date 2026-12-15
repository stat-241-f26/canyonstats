#' Reed Color
#' 
#' Establishes palette in named form for creation of reed palette function
#'
#' @returns assigns color names to corresponding hex codes
#' @export
#'
#' @examples reed_color()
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

