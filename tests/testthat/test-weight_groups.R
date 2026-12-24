test_that("weight_groups creates a valid output file", {

  withr::local_dir(withr::local_tempdir())

  weight_groups(
    group = c(1, 2),
    weight = c(40, 20.5)
  )

  expect_true(file.exists("weight_groups.txt"))

  result <- read.table(
    "weight_groups.txt",
    header = FALSE
  )

  expect_equal(nrow(result), 2L)
  expect_equal(ncol(result), 2L)
  expect_equal(result$V1, c(1, 2))
  expect_equal(result$V2, c(40, 20.5))
})

test_that("weight_groups rejects invalid group IDs", {

  expect_error(
    weight_groups(c(1, 1), c(40, 20)),
    "unique group IDs"
  )

  expect_error(
    weight_groups(c(1, 1.5), c(40, 20)),
    "integer group IDs"
  )

  expect_error(
    weight_groups(c(1, NA), c(40, 20)),
    "integer group IDs"
  )

  expect_error(
    weight_groups(numeric(0), numeric(0)),
    "integer group IDs"
  )
})

test_that("weight_groups rejects invalid weights", {

  expect_error(
    weight_groups(c(1, 2), 40),
    "same length"
  )

  expect_error(
    weight_groups(c(1, 2), c(40, NA)),
    "finite numeric values"
  )

  expect_error(
    weight_groups(c(1, 2), c(40, Inf)),
    "finite numeric values"
  )
})
