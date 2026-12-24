#' Create a feature list from raster files
#'
#' This function generates a feature list from raster files in a specified
#' directory, adding optional attributes to the list based on user-defined
#' parameters. The resulting feature list is written to a text file. Supported
#' raster formats include GeoTIFF (.tif, .tiff), ERDAS Imagine (.img), and ASCII
#' Grid (.asc).
#'
#'
#' @param spp_file_dir A character string specifying the directory containing
#'   the raster files.
#' @param weight An optional numeric vector (`float`) to assign weights to the
#'   features in the list.
#' @param group An optional integer vector (`int`) representing the output group
#'   number for each raster.
#' @param threshold An optional numeric vector (`float`) representing threshold
#'   values for each raster. If thresholding is applied, values in the input
#'   raster below the threshold are set to zero. Layers that contain only zeros
#'   after thresholding are removed from the analysis.
#' @param weight_group An optional integer vector (`int`) specifying the
#'   weight group to which each feature belongs. A single value assigns all
#'   features to the same weight group. If individual weights are not
#'   specified, all features are given a weight of 1.
#'
#' @returns A text file containing a feature list of rasters along with any
#'   additional attributes specified by the user.
#'
#'
#' @importFrom utils write.table
#'
#' @examples
#' \donttest{
#' withr::with_tempdir({
#'
#'   file.create("species1.tif")
#'   file.create("species2.tif")
#'
#'   feature_list(spp_file_dir = ".")
#' })
#' }
#' @family preprocessing
#' @export
feature_list <- function(spp_file_dir,
                         weight = NULL,
                         group = NULL,
                         threshold = NULL,
                         weight_group = NULL) {

  # Hardcoded values
  filename <- "feature_list.txt"
  recursive <- TRUE
  spp_file_pattern <- ".+\\.(tif|tiff|img|asc)$"

  # List rasters in the target directory
  target_rasters <- list.files(path = spp_file_dir,
                               pattern = spp_file_pattern,
                               full.names = TRUE,
                               recursive = recursive)

  if (length(target_rasters) == 0) {
    stop("No raster files (.tif, .tiff, .img, or .asc) were found in the '", spp_file_dir, "' folder.")
  }

  # Create the feature list dataframe, starting with filenames
  feature_list <- data.frame(filename = target_rasters)


  # Add weight group membership
  if (!is.null(weight_group)) {

    if (!is.numeric(weight_group) ||
        any(!is.finite(weight_group)) ||
        any(weight_group != floor(weight_group))) {
      stop("'weight_group' must contain integer group IDs.")
    }

    if (!(length(weight_group) %in% c(1L, nrow(feature_list)))) {
      stop(
        "'weight_group' must have length 1 or match ",
        "the number of raster files."
      )
    }

    if (is.null(weight)) {
      feature_list$weight <- 1
    }

    feature_list$wgrp <- weight_group
  }

  # Add non-null parameters to the dataframe
  if (!is.null(weight)) feature_list$weight <- weight
  if (!is.null(group)) feature_list$group <- group
  if (!is.null(threshold)) feature_list$threshold <- threshold

  # Ensure column headers are in quotes
  colnames(feature_list) <- paste0('"', colnames(feature_list), '"')

  # Write the feature list
  write.table(feature_list, file = filename, row.names = FALSE, quote = FALSE, col.names = TRUE)

  message("Feature list ", filename, " has been created.")
}
