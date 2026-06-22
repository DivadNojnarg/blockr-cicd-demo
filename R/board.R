# Source of truth: the authored blockr board.
#
# This is what you build interactively in the blockr UI and save. Running this
# file constructs the board and validates it. It is NOT executed in the data
# pipeline (that is `pipeline.R`, the code blockr generates from this board).
# CI runs this file in a separate job to gate that the authored board still
# constructs against the pinned block versions.

library(blockr.core)
library(blockr.io)     # new_read_block / new_write_block
library(blockr.dplyr)  # new_filter_block

build_board <- function(input = "data/cat_breeds.csv",
                        output = "cat_breeds_clean.csv") {
  new_board(
    blocks = c(
      read   = new_read_block(path = input, source = "path"),
      filter = new_filter_block(
        conditions = list(
          list(type = "numeric", column = "child_friendly", op = ">=", value = 4),
          list(type = "values",  column = "origin",
               values = list("United States", "United Kingdom"), mode = "include")
        ),
        operator = "&"
      ),
      write  = new_write_block(directory = ".", filename = output, format = "csv")
    ),
    links = c(
      new_link(from = "read",   to = "filter", input = "data"),
      new_link(from = "filter", to = "write",  input = "data")
    )
  )
}

if (sys.nframe() == 0L) {
  board <- validate_board(build_board())
  cat(
    "Board OK:", length(board_blocks(board)), "blocks,",
    length(board_links(board)), "links\n"
  )
}
