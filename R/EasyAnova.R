
#' A function to guide new users in how to use an Anova, with built in suggestions and directions to other useful functions
#'
#' @returns
#' @export
#'
#' @examples
EasyAnova <- function() {
  cat("Confused about something? You can run the function 'HowToAnova()' for an explaination!")
  aov(dependent.var ~ independent.var, dataset.name)
}