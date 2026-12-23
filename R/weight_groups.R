#' Create a Zonation weight groups file
#'
#' This function generates a text file defining the weight assigned
#' to each group of features in a Zonation analysis.
#'
#' @param group An integer vector (`int`) specifying the weight group IDs
#'   used in the feature list.
#' @param weight A numeric vector (`float`) specifying the total weight
#'   assigned to each group.
#'
#' @returns A text file containing weight group IDs and their
#'   corresponding weights.
#'
#' @importFrom utils write.table
#'
#' @examples
#' withr::with_tempdir({
#'
#'   weight_groups(
#'     group = c(1, 2),
#'     weight = c(40, 20)
#'   )
#' })
#'
#' @family preprocessing
#' @export
weight_groups <- function(group, weight) {

  # Hardcoded filename
  filename <- "weight_groups.txt"

  # Validate group IDs
  if (!is.numeric(group) ||
      length(group) == 0L ||
      any(!is.finite(group)) ||
      any(group != floor(group))) {
    stop("'group' must contain integer group IDs.")
  }

  if (anyDuplicated(group)) {
    stop("'group' must contain unique group IDs.")
  }

  # Validate group weights
  if (!is.numeric(weight) ||
      any(!is.finite(weight))) {
    stop("'weight' must contain finite numeric values.")
  }

  if (length(group) != length(weight)) {
    stop("'group' and 'weight' must have the same length.")
  }

  # Create the weight groups dataframe
  weight_groups <- data.frame(
    group = group,
    weight = weight
  )

  # Write the weight groups file
  write.table(
    weight_groups,
    file = filename,
    row.names = FALSE,
    col.names = FALSE,
    quote = FALSE,
    sep = " ",
    dec = "."
  )

  message("Weight groups file ", filename, " has been created.")
}
