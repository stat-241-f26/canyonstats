function1 <- function() {
  a <- "Anova"
  
  print(paste(a, "is a statistical thing"))
  
  print("*********")
  print("ANOVA INFO") 
  print("*********")
}

function1()

EasyAnova <- function() {
  cat("Confused about something? You can run the function 'HowToAnova()' for an explaination!")
  aov(dependent.var ~ independent.var, dataset.name)
}


#first functions for "how to" are here 
#to see how these look try running in a quarto doc :) --> use \n to create a totally new 
#line so text is more readable 

HowToAnova <- function()  {
  cat("An Analysis of Variance, or ANOVA, is a statistical method used to compare means between three or more groups to test if the difference between groups is meaningful.\n", sep = "\n")
  cat("To use an Anova, first consider what your categorical and numeric variables are. This will help you understand how to use the function")
  cat("We will walk you through the steps of using an Anova!")
}

HowToTukeysHSD <- function () {
  cat("plotting...blah blah blah")
  cat("more explaination...")
}


HowToPlot <- function () {
  cat("plotting...blah blah blah")
  cat("more explaination...")
}


HowToConfidenceInterval <- function () {
  cat("Confidence Intervals...blah blah blah")
  cat("more explaination...")
}


HowToStandardDeviation <- function () {
  cat("The standard deviation is......blah blah blah")
  cat("more explaination...")
}





