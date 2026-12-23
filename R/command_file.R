#' Create a Zonation command file
#'
#' This function generates a command file for running Zonation and specifies
#' the analysis options and related parameters. The file is saved with a `.cmd`
#' (Windows) or `.sh` (Linux) suffix.
#'
#' @param os Operating system. By default, the system is detected automatically.
#'   Alternatively, users can explicitly specify "Windows" or "Linux".
#' @param zonation_path The specification for the path where Zonation 5 is
#'   installed.
#' @param flags Flags that control which analysis options are used. Used to
#'   include single letter codes that switch analysis options on. Available
#'   options are: a, w, W, g, h, x, X, t.
#' @param area Optional non-negative integer specifying the administrative unit
#'   to analyze. The value corresponds to an integer ID in the analysis area
#'   mask raster. Requires "a" to be included in `flags`.
#'   Default is NULL, meaning no specific administrative unit is selected.
#'   Setting `area = 0` applies the basic analysis area mask.
#' @param marginal_loss_mode Character string specifying the marginal loss rule.
#'   Available options are "CAZ1", "CAZ2", "ABF", "CAZMAX", "LOAD", and "RAND".
#'   Default is "CAZ2".
#' @param gui_activated This parameter controls whether the Zonation Graphical User
#'   Interface (GUI) is launched when running the command file. Default is
#'   FALSE.
#' @param settings_file Character string specifying the settings file. Default
#'   is "settings_file.z5".
#' @param output_dir A character string specifying the name of the output
#'   directory where the analysis results will be saved. Default is "output".
#'
#' @returns A Zonation command file containing the specified analysis options.
#'
#'
#' @examples
#' \donttest{
#' withr::with_tempdir({
#'
#'   tmp_settings <- tempfile(fileext = ".z5")
#'   writeLines("feature list file = feature_list.txt", tmp_settings)
#'
#'   command_file(
#'     zonation_path = "path/to/zonation",
#'     settings_file = tmp_settings
#'   )
#'
#'   command_file(
#'     zonation_path = "path/to/zonation",
#'     marginal_loss_mode = "ABF",
#'     gui_activated = TRUE,
#'     settings_file = tmp_settings
#'   )
#' })
#' }
#'
#' @family preprocessing
#' @export
command_file <- function(os = "os_detection",
                         zonation_path,           # Required parameter
                         flags = "",
                         marginal_loss_mode = "CAZ2",
                         gui_activated = FALSE,
                         settings_file = "settings_file.z5",
                         output_dir = "output",
                         area = NULL) {

  # Set the command_file parameter to a fixed value
  command_file <- "command_file"

  # Set results directory to a fixed value
  results_directory <- output_dir  # Directory for analysis results

  # Validate required parameters
  if (missing(zonation_path)) {
    stop("'zonation_path' must be provided.")
  }

  # Detect OS automatically if requested
  if (os == "os_detection") {
    os <- if (.Platform$OS.type == "windows") "Windows" else "Linux"
  }

  allowed_modes <- c("CAZ1", "CAZ2", "ABF", "CAZMAX", "LOAD", "RAND")

  if (!marginal_loss_mode %in% allowed_modes) {
    stop(
      "'marginal_loss_mode' must be one of: ",
      paste(allowed_modes, collapse = ", "),
      "."
    )
  }

  if (!file.exists(settings_file)) {
    stop(
      "Settings file not found: '", settings_file, "'."
    )
  }

  # Validate flags
  if (flags != "") {
    allowed_flags <- c("a", "w", "W", "g", "h", "x", "X", "t")
    flag_chars <- strsplit(flags, "")[[1]]

    invalid_flags <- setdiff(flag_chars, allowed_flags)
    if (length(invalid_flags) > 0) {
      stop(
        "Invalid analysis option flag(s): ",
        paste(invalid_flags, collapse = ", "),
        ". Flags activate analysis options and must be one or more of: ",
        paste(allowed_flags, collapse = ", "),
        "."
      )
    }
  }

  # Validate administrative unit selection
  if (!is.null(area)) {

    if (!is.numeric(area) ||
        length(area) != 1L ||
        is.na(area) ||
        !is.finite(area) ||
        area < 0 ||
        area != floor(area)) {
      stop("'area' must be a single non-negative integer.")
    }

    if (!grepl("a", flags, fixed = TRUE)) {
      stop("Administrative unit selection requires 'a' in 'flags'.")
    }
  }

  # Ensure the output command file has the correct extension based on OS
  if (os == "Windows" && !grepl("\\.cmd$", command_file)) {
    command_file <- paste0(command_file, ".cmd")
  } else if (os == "Linux" && !grepl("\\.sh$", command_file)) {
    command_file <- paste0(command_file, ".sh")
  }

  # Build the command template
  if (os == "Windows") {
    command_template <- paste0("@setlocal\n",
                               "@PATH=", zonation_path, ";%PATH%\n",
                               "z5")
  } else if (os == "Linux") {
    command_template <- paste0("#!/bin/sh\n",
                               "export PATH=", zonation_path, ":$PATH\n",
                               "zonation5")
  } else {
    stop("Unknown value for 'os'. Please use 'Windows' or 'Linux'.")
  }

  # Add flags
  if (flags != "") {
    command_template <- paste0(command_template, " -", flags)
  }

  # Add administrative unit selection
  if (!is.null(area)) {
    command_template <- paste0(command_template, " --area=", area)
  }

  # Add marginal loss mode
  command_template <- paste0(command_template, " --mode=", marginal_loss_mode)

  # Add GUI flag if needed
  if (gui_activated) {
    command_template <- paste0(command_template, " --gui")
  }

  # Add settings file and results directory (for analysis results)
  command_template <- paste0(command_template, " ", settings_file, " ", results_directory)

  # Write command to file
  writeLines(command_template, command_file)

  # Set executable permission on Linux
  if (os == "Linux") {
    Sys.chmod(command_file, mode = "0755")
  }

  message("Command file created: ", command_file)
}
