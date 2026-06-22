# Assertions on the pipeline output. Run after pipeline.R in CI. Fails loudly
# (non-zero exit) if the contract is broken, which fails the job.

stopifnot(file.exists("cat_breeds_clean.csv"))

out <- read.csv("cat_breeds_clean.csv", stringsAsFactors = FALSE)

# non-empty
stopifnot(nrow(out) > 0)

# schema preserved
expected_cols <- c("name", "origin", "child_friendly")
stopifnot(all(expected_cols %in% names(out)))

# the filter actually held
stopifnot(all(out$child_friendly >= 4))
stopifnot(all(out$origin %in% c("United States", "United Kingdom")))

cat("All checks passed:", nrow(out), "rows\n")
