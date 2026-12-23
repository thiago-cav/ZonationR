test_that("feature_list creates a valid output file", {
  # Create temporary directories
  temp_dir <- tempfile()
  dir.create(temp_dir)

  # Create dummy raster files
  raster_files <- file.path(temp_dir, c("raster1.tif", "raster2.tif"))
  file.create(raster_files)

  # Run the function (no output_dir specified)
  feature_list(
    spp_file_dir = temp_dir
  )

  # Check if the output file was created in the current working directory
  output_file <- "feature_list.txt"
  expect_true(file.exists(output_file))

  # Read and verify basic structure
  output_data <- read.table(output_file, header = TRUE)
  expect_equal(nrow(output_data), length(raster_files))  # Should match the number of raster files
  expect_equal(ncol(output_data), 1)  # Should contain only filenames if no other params are set

  # Cleanup
  unlink(temp_dir, recursive = TRUE)
  unlink(output_file)
})

test_that("feature_list supports weight groups", {

  withr::local_dir(withr::local_tempdir())

  file.create(c("sp1.tif", "sp2.tif", "sp3.tif"))

  feature_list(
    spp_file_dir = ".",
    weight = c(1, 2, 1),
    group = c(3, 3, 4),
    weight_group = c(1, 1, 2)
  )

  result <- read.table("feature_list.txt", header = TRUE)

  expect_equal(result$weight, c(1, 2, 1))
  expect_equal(result$group, c(3, 3, 4))
  expect_equal(result$wgrp, c(1, 1, 2))
})

test_that("feature_list assigns default weights to weight groups", {

  withr::local_dir(withr::local_tempdir())

  file.create(c("sp1.tif", "sp2.tif", "sp3.tif"))

  feature_list(
    spp_file_dir = ".",
    weight_group = 1
  )

  result <- read.table("feature_list.txt", header = TRUE)

  expect_equal(result$weight, c(1, 1, 1))
  expect_equal(result$wgrp, c(1, 1, 1))
})


test_that("feature_list rejects invalid weight groups", {

  withr::local_dir(withr::local_tempdir())

  file.create(c("sp1.tif", "sp2.tif", "sp3.tif"))

  expect_error(
    feature_list(".", weight_group = c(1, 2)),
    "must have length"
  )

  expect_error(
    feature_list(".", weight_group = c(1, 1.5, 2)),
    "integer group IDs"
  )

  expect_error(
    feature_list(".", weight_group = c(1, NA, 2)),
    "integer group IDs"
  )
})
