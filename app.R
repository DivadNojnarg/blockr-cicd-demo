# Interactive entry point. Launches the authored board in the blockr UI.
#
#   Rscript app.R           # or click "Run App" in RStudio
#
# Once it is running, open the "Generate code" menu in the board to export the
# reproducible R script. That exported code is what `pipeline.R` holds and what
# CI runs headlessly. Edit the board here, re-export, paste into pipeline.R.

library(blockr.core)
library(blockr.io)
library(blockr.dplyr)

source("R/board.R")  # provides build_board()

serve(build_board())
