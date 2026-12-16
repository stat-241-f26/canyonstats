
  
test_that("check class", {
    sample1 <-  data.frame( 
      values = c(10, 15, 16, 12, 11, 10), 
      values2 = c(13, 20, 2, 23, 5, 12),
      category = c("a", "b", "a", "a", "b", "a"))
    
    
    
    p <- EasyScatterplot(sample1, values, values2, category)
  
    expect_s3_class(p, "ggplot")
  })
  
  
  
test_that("does it error when it should error?", {
    sample1 <-  data.frame( 
      values = c(10, 15, 16, 12, 11, 10), 
      category = c("a", "b", "a", "a", "b", "a"))
    
    
    expect_error(EasyPopEstimate(sample1, category, values))
  })
  
  
  
  
  
