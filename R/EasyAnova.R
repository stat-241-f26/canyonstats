
#' A function to guide new users in how to use an Anova
#' 
#' This function performs an Anova on the data provided, with easy examples and easy directions the user can follow to find more information about how to use the function.
#'
#' @param dependent.var is the dependent variable. It must be numeric.
#' @param independent.var is the independent variable, it must be a character or a factor. These would be the levels your treatment, for example, "lake" versus "pond" for location.
#' @param dataset.name is the name of the data set you are using.
#' 
#' @returns the summary table of the anova, and comments directing the user to a function that will output a step by step guide to coding the Anova, and interpreting it
#' @export
#' 
#'
#' @examples EasyAnova(Number_of_Fish, Location, pop_count)


EasyAnova <- function(dependent.var, independent.var, dataset.name) {
  cat("Confused about something? You can run the function\n",
  "HowToAnova()\n", 
  "This function will print an explaination of how to use the code.", 
  "If you want to know more about how an ANOVA works mathematically, and guidence", 
  "on how to interpret your results, run:\n", 
  "ExplainAnova()\n", 
  "If you want to know more about how to use the code and need guidance, run:\n",
  "HowToAnova()\n", sep = "\n")
  
  
  #determine if variables are of the correct class
 
  x_class <- dataset.name |>
    dplyr::pull({{dependent.var}})
  if(!is.numeric(x_class)) {
  stop('The variable you have provided is not numeric, please provide a numeric variable')
  }
  
  y_class <- dataset.name |>
    dplyr::pull({{independent.var}})
  if(!is.character(y_class)&&!is.factor(y_class)) {
  stop('The variable you have provided is not categorical (aka a character or factor) please provide a categorical variable!')
  }

# turns the column names from objects into strings? I guess. Lowkey, Idk!
  
    dependent.var.name <- dataset.name |> 
      dplyr::select({{dependent.var}}) |>
      base::colnames()
    
    independent.var.name <- dataset.name |> 
      dplyr::select({{independent.var}}) |>
      base::colnames()
    
model <- aov(formula(paste(dependent.var.name, "~", independent.var.name)), data = dataset.name) 

summary(model)

} 




