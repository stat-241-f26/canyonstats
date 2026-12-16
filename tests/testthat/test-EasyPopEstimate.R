library(testthat)



test_that("does it error when it should error?", {
  sample1 <-  data.frame( 
    values = c(10, 15, 16, 12, 11, 10), 
    category = c("a", "b", "a", "a", "b", "a"))
  
  
  expect_error(EasyPopEstimate(category, values, sample1))
})


