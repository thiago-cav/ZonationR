# Create a Zonation weight groups file

This function generates a text file defining the weight assigned to each
group of features in a Zonation analysis.

## Usage

``` r
weight_groups(group, weight)
```

## Arguments

- group:

  An integer vector (`int`) specifying the weight group IDs used in the
  feature list.

- weight:

  A numeric vector (`float`) specifying the total weight assigned to
  each group.

## Value

A text file containing weight group IDs and their corresponding weights.

## See also

Other preprocessing:
[`command_file()`](https://thiago-cav.github.io/ZonationR/reference/command_file.md),
[`feature_list()`](https://thiago-cav.github.io/ZonationR/reference/feature_list.md),
[`settings_file()`](https://thiago-cav.github.io/ZonationR/reference/settings_file.md)

## Examples

``` r
withr::with_tempdir({

  weight_groups(
    group = c(1, 2),
    weight = c(40, 20)
  )
})
#> Weight groups file weight_groups.txt has been created.
```
