
<!-- README.md is generated from README.Rmd. Please edit that file -->

# DataTidyGelaDURT

<!-- badges: start -->
<!-- badges: end -->

The goal of DataTidyGelaDURT is to provide easy, documented access to
the datasets analysed in [Effects of BCG vaccination on donor
unrestricted T cells in two prospective cohort studies (Gela,
2022)](https://doi.org/10.1016/j.ebiom.2022.103839). The companion
project, [`ReportGelaDURT`](https://github.com/SATVILab/ReportGelaDURT),
analyses the data and produces the paper figures.

Due to privacy concerns, raw data are not publicly available. Please
email Thomas Scriba at `thomas.scriba@uct.ac.za` should you require
access.

Note that the package has been updated since the paper was published,
and the version at the time of publication is available [as a GitHub
release](https://github.com/SATVILab/DataTidyGelaDURT/releases/tag/v1.0.0).

## Installation

To install the latest version of `DataTidyGelaDURT` from
[GitHub](https://github.com/), run the following:

``` r
if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")
remotes::install_github("SATVILab/DataTidyGelaDURT")
```

To install the version of `DataTidyGelaDURT` as when submitted for final
publication, run the following:

``` r
if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")
remotes::install_github("SATVILab/DataTidyGelaDURT@v1.0.0")
```

## Data sets

**Infant memory data.** In `data_tidy_mem`, both BCG groups reuse the same
25 row labels in `pid`. Do not pair infants across groups or use these labels
to join clinical data. Individual linkage requires a verified participant map.
Version 1.2.1 clarifies this limitation and leaves the measurements unchanged.

The following datasets are available:

|          Dataset          |
|:-------------------------:|
|  data\_tidy\_clin\_adult  |
| data\_tidy\_clin\_infant  |
|     data\_tidy\_freq      |
|  data\_tidy\_freq\_ifng   |
| data\_tidy\_hladr\_adult  |
| data\_tidy\_hladr\_infant |
|      data\_tidy\_mem      |

Use `?DataTidyGelaDURT::<dataset_name>` to see documentation for each
dataset.

CSV versions of the data are available inside `inst/extdata/`. Once
installed, the following R code will give the path to the CSV files:
`system.file("extdata", package = "DataTidyGelaDURT")`.

## Project structure

The data are processed using `Rmd` files inside `data-raw/`.

## Licence and acknowledgements

We thank the University of Cape Town, Mark Hatherill and Thomas J. Scriba for their contributions.

This package is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Separate access conditions apply to study source files.

## Development

Open the repository in a devcontainer using `ghcr.io/miguelrodo/devcontainers-main:v1.18.0`. For historical analysis, restore the project lockfile separately.
