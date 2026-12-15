#' HowToAnova
#'
#'This function creates a text explanation of how to code the 'EasyAnova()' function for new users. It has no inputs. 
#'
#' @returns  a step by step guide to how to code an Anova.
#' 
#' @export
#' @examples 
#' HowToAnova()
#'
#' 
#' 
HowToAnova <- function()  {
  cat("In order to run an ANOVA, you can use the function\n", 
      "EasyAnova() that is provided in this package. In order to use a function, we must understand what its inputs are!", 
      "In this package, the EasyAnova() function has the following inputs:\n", 
      "EasyAnova(dependent.var, independent.var, dataset.name)\n", 
      "For dependent.var, the function expects a numeric variable", 
      "For independent.var, the function expects a categorical variable", 
      "For dataset.name, the function expects the name of your dataset\n", 
      "For example, you could run an Anova using our dataset pop_count, and the code would look like so:\n", 
      "EasyAnova(Number_of_Fish, Location, pop_count)", 
      "make sure to type in column names exactly, any mistypes may cause issues.\n", 
      "We have included this information in these functions to make it more accessible to a first time learner, but if you are looking", 
      "for more information in another package in the future you can run ?functionname() in your console, and information will pop up in your viewer!", sep = "\n")
}
