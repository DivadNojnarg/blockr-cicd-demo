# Reproducible pipeline: the R code blockr exports from `R/board.R` via the
# board's "Generate code" menu, run headlessly with no Shiny.
#
# The block expressions below are copied verbatim from blockr's output, with
# only the file paths lifted to arguments so CI can point them at the committed
# fixture. blockr names each block result after its id, so `read` feeds
# `filter` feeds `write`.

library(readr)
library(dplyr)

args   <- commandArgs(trailingOnly = TRUE)
input  <- if (length(args) >= 1) args[[1]] else "data/cat_breeds.csv"
output <- if (length(args) >= 2) args[[2]] else "cat_breeds_clean.csv"

# --- begin blockr-generated code -------------------------------------------
read <- local(readr::read_csv(
  file = input, col_names = TRUE, skip = 0, n_max = Inf, quote = "\"",
  locale = readr::locale(encoding = "UTF-8"), show_col_types = FALSE
))

filter <- local(dplyr::filter(
  read, child_friendly >= 4 & origin %in% c("United States", "United Kingdom")
))

write <- with(list(data = filter), {
  readr::write_csv(x = data, file = output, quote = "all", na = "")
  data
})
# --- end blockr-generated code ---------------------------------------------

cat("Wrote", nrow(write), "rows to", output, "\n")
