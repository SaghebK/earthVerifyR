test_that("bias_score and rmse_score match reference calculations", {
  fc <- c(10.0, 12.0, NA, 15.0)
  obs <- c(9.0, 12.0, 11.0, 13.0)

  expect_equal(bias_score(fc, obs), mean(fc - obs, na.rm = TRUE))
  expect_equal(rmse_score(fc, obs), sqrt(mean((fc - obs)^2, na.rm = TRUE)))
})

test_that("mismatched lengths throw an error", {
  expect_error(bias_score(1:3, 1:2))
  expect_error(rmse_score(1:3, 1:2))
})
