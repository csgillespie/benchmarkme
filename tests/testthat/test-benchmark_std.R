test_that("Test benchmark_std", {
  skip_on_cran()
  skip_on_travis()
  expect_error(benchmark_std(runs = 0))
  res = benchmark_std(runs = 1)
  expect_equal(nrow(res), 15)
  expect_equal(ncol(res), 6)
})

test_that("bm_matrix_cal_manip reports 2,500 x 2,500 matrix", {
  skip_on_cran()
  expect_message(
    bm_matrix_cal_manip(runs = 1, verbose = TRUE),
    "Creation, transp., deformation of a 2,500 x 2,500 matrix"
  )
})
