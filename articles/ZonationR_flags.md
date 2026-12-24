# Analysis flags in ZonationR

*ZonationR* provides a set of single-letter flags that control analysis
options through
[`command_file()`](https://thiago-cav.github.io/ZonationR/reference/command_file.md).
Certain flags require specific columns in the feature list (e.g.,
`weight`, `wgrp`, or `group`), while others need additional raster or
text files supplied via
[`settings_file()`](https://thiago-cav.github.io/ZonationR/reference/settings_file.md).
As **additional material to the function documentation**, this vignette
provides a guide to the available analysis flags and their relationships
to feature and settings inputs, helping users better understand how to
configure *ZonationR* workflows.

### Feature list

The
[`feature_list()`](https://thiago-cav.github.io/ZonationR/reference/feature_list.md)
function produces a file specifying biodiversity features (e.g., species
or habitat distributions). Users can assign individual weights, weight
groups, output groups, and thresholds. Columns in the feature list, such
as `weight`, `wgrp`, `group`, and `threshold`, are used by Zonation
according to the flags set in
[`command_file()`](https://thiago-cav.github.io/ZonationR/reference/command_file.md).
The `weight_group` argument is written to the `wgrp` column of the
feature list.

| FeatureListColumn | ParameterFlags | DataType | Explanation |
|:---|:---|:---|:---|
| filename | \- | string | Feature distribution file name |
| weight | w, W | floating-point | Feature weight |
| wgrp | W | integer | Weight group number |
| group | g | integer | Output group number |
| threshold | t | floating-point | Numeric threshold below which values are cut to zero |

Table 1. Feature list columns and their associated analysis flags
{.table}

### Settings file

The
[`settings_file()`](https://thiago-cav.github.io/ZonationR/reference/settings_file.md)
function generates a configuration file that defines the inputs for a
Zonation analysis. Some inputs, such as analysis area masks, hierarchic
masks, or weight group definitions, are optional but require activation
via the corresponding flags in
[`command_file()`](https://thiago-cav.github.io/ZonationR/reference/command_file.md).
File inputs include the feature list (i.e., the output from the
[`feature_list()`](https://thiago-cav.github.io/ZonationR/reference/feature_list.md)
function), optional external solutions (`external solution`), analysis
area masks (`analysis area mask layer`), hierarchic masks
(`hierarchic mask layer`), cost layers (`cost layer`), and weight group
definitions (`weight groups file`), which can be generated using
[`weight_groups()`](https://thiago-cav.github.io/ZonationR/reference/weight_groups.md).

| FileParameter            | CommandFlag     | RequiredFileType      |
|:-------------------------|:----------------|:----------------------|
| feature list file        | always required | plain text file       |
| external solution        | –mode=LOAD      | floating-point raster |
| analysis area mask layer | a               | integer raster        |
| hierarchic mask layer    | h               | integer raster        |
| cost layer               | x, X            | floating-point raster |
| weight groups file       | W               | plain text file       |

Table 2. Settings file parameters and their requirements {.table}

### Command file

Analysis options in *ZonationR* are controlled via single-letter flags
specified in
[`command_file()`](https://thiago-cav.github.io/ZonationR/reference/command_file.md).
Some flags require corresponding columns in the feature list (e.g.,
`weight`, `wgrp`, `group`, or `threshold`), while others require
additional raster or text files supplied through
[`settings_file()`](https://thiago-cav.github.io/ZonationR/reference/settings_file.md).
The table below summarizes the available flags, the required feature
list columns, and any additional inputs needed.

| Flag | Explanation | FeatureListColumn | AdditionalInput |
|:---|:---|:---|:---|
| a | Use analysis area mask | \- | 1 integer raster (analysis area) |
| w | Apply feature weights | weight | \- |
| W | Apply feature weights and weight groups | weight, wgrp | Weight groups file (text) |
| g | Use output groups | group | \- |
| h | Hierarchic analysis | \- | 1 integer raster (hierarchic mask) |
| x | Include cost in outputs only | \- | 1 floating-point raster |
| X | Include cost in prioritization | \- | 1 floating-point raster |
| t | Apply thresholding | threshold | \- |

Table 3. Analysis flags available in *ZonationR* and their requirements
{.table}
