# IKEA product data

## Provenance

- **File:** `ikea.csv`
- **Snapshot:** TidyTuesday, 2020-11-03
- **TidyTuesday source:** <https://github.com/rfordatascience/tidytuesday/tree/main/data/2020/2020-11-03>
- **Original source:** Ahmed Kallam, *IKEA Furniture*, a web scrape of IKEA Saudi Arabia on 2020-04-20: <https://www.kaggle.com/datasets/ahmedkallam/ikea-sa-furniture-web-scraping>
- **Downloaded for this repository:** 2026-08-04
- **Shape:** 3,694 rows and 14 columns (including the source index column).

The TidyTuesday repository is CC0-1.0. The upstream Kaggle data page should be consulted before redistribution or commercial reuse because upstream terms and trademark rights are separate from this project's MPL-2.0 license. This repository preserves the unmodified TidyTuesday CSV snapshot for reproducibility.

## Missing values

Empty CSV fields are read as `NA`. The text `No old price` means that an earlier price was not supplied; it is not parsed as a number in this analysis.

## Data dictionary

| Variable | Type | Meaning |
|---|---|---|
| `...1` | integer | Row index from the distributed CSV |
| `item_id` | integer | Product identifier |
| `name` | character | Product range/name |
| `category` | character | Furniture category |
| `price` | numeric | Listed price in Saudi riyals (SAR) |
| `old_price` | character | Previous-price field or `No old price` |
| `sellable_online` | logical | Whether the item was sellable online |
| `link` | character | Product page URL at collection time |
| `other_colors` | character | Whether other colors were offered |
| `short_description` | character | Short product description |
| `designer` | character | Designer, where supplied |
| `depth` | numeric | Product depth in centimeters |
| `height` | numeric | Product height in centimeters |
| `width` | numeric | Product width in centimeters |

The analysis primarily uses `category`, `price`, `depth`, `height`, and `width`.
