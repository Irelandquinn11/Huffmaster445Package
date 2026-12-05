test_that("FizzBuzz output has the same length as n", {
  expect_equal(length(FizzBuzz(5)), 5)
  expect_equal(length(FizzBuzz(10)), 10)
  expect_equal(length(FizzBuzz(50)), 50)
})

test_that("FizzBuzz gives an error for negative n", {
  expect_error(FizzBuzz(-5), "n cannot be negative.")
})

test_that("FizzBuzz gives an error for zero", {
  expect_error(FizzBuzz(0), "n cannot be zero.")
})

test_that("FizzBuzz gives an error for infinite n", {
  expect_error(FizzBuzz(Inf), "n must be a single positive integer.")
})
