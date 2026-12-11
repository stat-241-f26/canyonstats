
#' A function to guide new users in how to use an Anova, with built in suggestions and directions to other useful functions
#'
#' @returns
#' @export
#'
#' @examples

##so actually there are problems with this and it is being grumpy, so I'm not going to finish it Rn. Theres like 
## more complex things I need to do to make it work idk. 
 
#EasyAnova <- function() {
#  cat("Confused about something? You can run the function 'HowToAnova()' for an explaination!")
#  aov(dependent.var ~ independent.var, dataset.name)
#}


EasyAnova <- function(dependent.var, independent.var, dataset.name) {
  cat("Confused about something? You can run the function 'HowToAnova()' for an explaination!")
  
  dependent.var.name <- dataset.name |> 
    dplyr::select({{dependent.var}}) |>
    base::colnames()
  
  independent.var.name <- dataset.name |> 
    dplyr::select({{independent.var}}) |>
    base::colnames()
  
  #determine if variables are numeric (dependent var must be numeric) 
  #independent vars must be factors or characters
  
  # x_class <- dataset.name |>
  #   dplyr::pull({{dependent.var}})
  #   is.numeric() 
  # stopifnot(x_class)
  # message("The variable you have provided is not numeric, please provide a numeric variable")
  # 
  # y_class <- dataset.name |>
  #   dplyr::pull({{independent.var}})
  #   stopifnot(is.character(y_class) || is.factor(y_class))
  # message("The variable you have provided is not categorical (aka a character or factor) please provide a categorical variable!")

   ###problems :(
aov(formula(paste(dependent.var.name, "~", independent.var.name)), data = dataset.name)
}

EasyAnova(Number_of_Fish, Location, pop_count)
