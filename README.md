# IKEA Retail Pricing and Product Analysis

[![R analysis](https://github.com/rzhang124/R_Project_Retail-Pricing-and-Product-Analysis/actions/workflows/analysis.yml/badge.svg)](https://github.com/rzhang124/R_Project_Retail-Pricing-and-Product-Analysis/actions/workflows/analysis.yml)
[![License: MPL 2.0](https://img.shields.io/badge/License-MPL%202.0-brightgreen.svg)](LICENSE)

A reproducible R analysis of IKEA Saudi Arabia product assortment and retail pricing. The project summarizes prices, compares product categories, and explores how product dimensions relate to price.

## Main findings

- The catalog contains 3,694 products across 17 categories.
- Prices are right-skewed, so the median is more representative of a typical item than the mean.
- Storage furniture, sofas, and beds are among the higher-priced categories on average; category comparisons should be interpreted descriptively rather than causally.

The exact results are generated from the included data by [analysis.Rmd](analysis.Rmd).

## Reproduce the analysis

Install R (4.3 or newer recommended), Pandoc, and the declared packages:

```r
install.packages(c("dplyr", "ggplot2", "knitr", "readr", "rmarkdown", "scales"))
```

From the repository root, validate the data and render an HTML report:

```sh
Rscript scripts/check.R
Rscript -e 'rmarkdown::render("analysis.Rmd", output_format = "html_document")'
```

The analysis reads `data/ikea.csv` using a repository-relative path and does not require network access.

## Repository contents

- `analysis.Rmd` — documented analysis and visualizations.
- `data/ikea.csv` — analysis snapshot from TidyTuesday.
- `data/README.md` — provenance, licensing notes, and data dictionary.
- `scripts/check.R` — automated structural and data-quality checks.
- `report.pdf` — rendered presentation from the original analysis.

## Data and trademarks

The dataset was originally scraped from IKEA Saudi Arabia and distributed through Kaggle, then curated by TidyTuesday. See [data/README.md](data/README.md) for provenance and reuse notes. IKEA names and trademarks belong to their respective owners; this independent educational project is not affiliated with or endorsed by IKEA.

## License and citation

Project-authored source and documentation are available under the [Mozilla Public License 2.0](LICENSE). Upstream data retains its own terms; MPL-2.0 does not relicense it. Citation metadata is in [CITATION.cff](CITATION.cff).
