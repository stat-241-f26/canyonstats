library(testthat)


sample1 <-  data.frame(
  values = list(c(1, 2, 4, 5, 6, 10), c(10, 11, 3, 20, 22, 15)),
  category = c("A", "B"))


res <- EasyConfidenceInterval(sample1)

library()
test_that("check class", {
  expect_true(is.numeric(res))
})


