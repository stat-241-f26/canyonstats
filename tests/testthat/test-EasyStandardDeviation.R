library(testthat)



test_that("check class", {
  sample1 <-  data.frame( 
    values = c(10, 15, 16, 12, 11, 10), 
    category = c("a", "b", "a", "a", "b", "a"))
  


res <- EasyStandardDeviation(sample1, category, values, TRUE)
  
  expect_true(is.numeric(res$sd))
})


library(testthat)



test_that("does it error when it should error?", {
  sample1 <-  data.frame( 
    values = c(10, 15, 16, 12, 11, 10), 
    category = c("a", "b", "a", "a", "b", "a"))
  
  
  expect_error(EasyStandardDeviation(sample1, values, category))
})
