#' ExplainAnova
#' 
#' This function creates a text explanation for how to interpret the results of an Anova, and points the user to further information.
#' 
#' @returns a text explanation of how to interpret the results of an Anova, and assumptions that must be checked before deciding to use an ANOVA
#' @export
#'
#' @examples ExplainAnova() There are no inputs for this function. 
#' 
ExplainAnova <- function()  {
  cat("An Analysis of Variance, or ANOVA, is a statistical method used to compare", 
  "means between three or more groups to test if the difference between groups is meaningful.", 
  "It's important to check some fundamental assumptions regarding your data before deciding that", 
  "an ANOVA is the test for you.\n", 
  "1. First, you need to consider the type of variables you are working with. An ANOVA requires a", 
  "quantitative response variable, and one or more categorical variables. For example, measuring", 
  "some outcome of multiple different treatments.\n", 
  "2. Next, check for normality in your data. Normal data takes a normal, or bell-shaped, distribution.", 
  "You can look for this distribution in your data by plotting a histogram of your response variable.\n",
  "3. If you have at least one categorical variable and a quantitative response, and your data is normally", 
  "distributed, you can move on! The next step is to build a model of the response variable as a function", 
  "of the independent variable. In r, we write this as model <- aov(response variable ~ independent variable(s), data).", 
  "This function will calculate the *test statistic*, a measure of how likely it is that the differences between your", 
  "groups are real and not caused by chance!\n",
  "4. Finally, when we call a summary table, using summary(model) we can see the output of our ANOVA test. Looking", 
  "at the p-value, this should tell you if there is a significant difference present between the means of any of your", 
  "groups. If you use the function 'EasyAnova()' you won't have to call a summary table of the model because that is built", 
  "into the function, and will appear automatically!\n", 
  "5. Summary table interpretation: Df = Degrees of Freedom. This is the number of levels", 
  "(in our example, number of treatments) of your categorical variable minus 1; F = Test statistic. how likely it is that", 
  "the differences between your groups are real and not caused by chance; Pr(>F) = p-value, or how likely it is that the", 
  "F-value would have occurred if the null hypothesis (no difference between means) were true.\n", 
  "6.If you are running your ANOVA on more than two levels of your categorical variable (ie. more than two treatment groups),", 
  "you will need a follow-up test. A commonly used follow up, or Post-Hoc test, is Tukey’s HSD. An Anova will only tell you that", 
  "there is or is not significant difference, but will not tell you which groups the significant difference is between.\n", 
  "for more information on running a Tukey's HSD, run\n", 
  "HowToTukeys",sep = "\n")
}
