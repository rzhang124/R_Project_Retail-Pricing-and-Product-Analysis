required_files <- c("analysis.Rmd", "DESCRIPTION", "README.md", "LICENSE",
                    "CITATION.cff", "data/ikea.csv", "data/README.md")
missing_files <- required_files[!file.exists(required_files)]
if (length(missing_files)) stop("Missing required files: ", paste(missing_files, collapse = ", "))

required_packages <- c("readr", "dplyr", "ggplot2", "knitr", "rmarkdown", "scales")
missing_packages <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages)) stop("Missing R packages: ", paste(missing_packages, collapse = ", "))

ikea <- readr::read_csv("data/ikea.csv", show_col_types = FALSE, name_repair = "unique")
required_columns <- c("item_id", "name", "category", "price", "old_price",
                      "sellable_online", "link", "other_colors", "short_description",
                      "designer", "depth", "height", "width")
stopifnot(nrow(ikea) == 3694L)
stopifnot(all(required_columns %in% names(ikea)))
stopifnot(!anyDuplicated(ikea))
stopifnot(all(ikea$price[!is.na(ikea$price)] >= 0))
stopifnot(dplyr::n_distinct(ikea$category) == 17L)
message("All project and data checks passed.")
