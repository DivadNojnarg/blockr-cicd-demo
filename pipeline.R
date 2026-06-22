# Generated pipeline: the reproducible R code blockr exports from `R/board.R`
# (the board's "Generate code" output). It is plain R with no Shiny and no
# blockr runtime dependency, so it runs anywhere `Rscript` does.
#
# Regenerate by editing the board, hitting "Generate code", and pasting here.
# Keep it in sync with R/board.R.

library(dplyr)
library(readr)

args   <- commandArgs(trailingOnly = TRUE)
input  <- if (length(args) >= 1) args[[1]] else "data/cat_breeds.csv"
output <- if (length(args) >= 2) args[[2]] else "cat_breeds_clean.csv"

# read block
data <- readr::read_csv(input, show_col_types = FALSE)

# filter block: child_friendly >= 4 AND origin in {US, UK}
data <- dplyr::filter(
  data,
  child_friendly >= 4 & origin %in% c("United States", "United Kingdom")
)

# write block
readr::write_csv(data, output)

cat("Wrote", nrow(data), "rows to", output, "\n")
