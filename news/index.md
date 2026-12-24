# Changelog

## ZonationR (development version)

- Added support for weight group analyses in Zonation 5 through the new
  [`weight_groups()`](https://thiago-cav.github.io/ZonationR/reference/weight_groups.md)
  function and extensions to
  [`feature_list()`](https://thiago-cav.github.io/ZonationR/reference/feature_list.md),
  [`settings_file()`](https://thiago-cav.github.io/ZonationR/reference/settings_file.md),
  and
  [`command_file()`](https://thiago-cav.github.io/ZonationR/reference/command_file.md)
  (flag `W`).
- Added support for administrative units analysis in
  [`command_file()`](https://thiago-cav.github.io/ZonationR/reference/command_file.md)
  through the new `area` argument, allowing users to select individual
  administrative units.

## ZonationR 1.0.1

CRAN release: 2026-04-21

🚀 First CRAN release

- Minor fixes and improvements following CRAN review

### Highlights

- **Many new functions** to support pre-processing, post-processing, and
  workflow automation.  
- **Comprehensive documentation** with 5 articles covering:
  - Single-variant analyses (Getting Started)  
  - Workflow with multiple variants  
  - Description of all analysis options available in ZonationR  
  - Output exploration and interpretation
  - Brief overview of spatial conservation prioritization

## ZonationR 1.0.0

- Initial version submitted to CRAN

## ZonationR 0.0.0.9000 (development version)

- Initial development of the package; basic functions available.
- Updated based on contributor suggestion: command_file() now
  auto-detects the OS
  ([\#4](https://github.com/thiago-cav/ZonationR/issues/4),
  [@kivistoilkka](https://github.com/kivistoilkka)).
- Added pre-flight and post-processing functions.
