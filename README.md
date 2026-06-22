# blockr CI/CD demo

Running a [blockr](https://blockr.site/) board end to end in CI, without a
browser.

blockr's design makes this clean: every block emits a quoted R expression, so a
board is a **code generator**. You author interactively, export the generated
script, and run that script in CI. No Shiny server, no headless Chrome for the
data path.

## Layout

| File | Role |
| --- | --- |
| `R/board.R` | The authored board (source of truth). Reads a CSV, filters, writes. |
| `pipeline.R` | The reproducible R script blockr generates from the board. Runs headlessly. |
| `tests/test-output.R` | Assertions on the output (non-empty, schema, filter held). |
| `data/cat_breeds.csv` | Input fixture (67 cat breeds). |
| `.github/workflows/pipeline.yml` | CI: run the pipeline + validate the board. |

## The flow

```
author in board ──save──▶ R/board.R   (source of truth, committed)
        │                      │
   Generate code          validate_board()
        ▼                      ▼
   pipeline.R  ──Rscript──▶ output CSV + assertions
```

## Run locally

```sh
Rscript pipeline.R                  # writes cat_breeds_clean.csv
Rscript tests/test-output.R         # asserts on it
Rscript R/board.R                   # validates the authored board (needs blockr.*)
```

`pipeline.R` accepts optional input/output paths:

```sh
Rscript pipeline.R data/cat_breeds.csv out.csv
```

## CI

Two jobs in `.github/workflows/pipeline.yml`:

1. **pipeline**: CRAN deps only (`dplyr`, `readr`). Runs `pipeline.R`, runs the
   assertions, uploads the output as an artifact. This is the part that has to
   be fast and reliable.
2. **validate-board**: installs `blockr.core` / `blockr.io` / `blockr.dplyr`
   from the [BMS r-universe](https://bristolmyerssquibb.r-universe.dev) (binary
   builds) and runs `R/board.R` to confirm the authored board still constructs
   against the current block versions.

Triggers: on push/PR to `main`, manual (`workflow_dispatch`), and a daily cron
(handy when the read block pulls from a live API instead of a committed
fixture).

## Reproducibility notes

- blockr serializes `ctor`/`pkg` per block, so the machine that restores or
  rebuilds a board needs those packages at compatible versions. Pin them
  (r-universe snapshot, `renv`, or a Docker image) for anything beyond a demo.
- Keep `pipeline.R` in sync with `R/board.R`: edit the board, re-export, paste.
- For live-API read blocks, point pipeline tests at a committed fixture and
  reserve the live fetch for the scheduled job.
