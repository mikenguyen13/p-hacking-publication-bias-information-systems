## ---------------------------------------------------------------------------
## run_all.R -- reproduce every table and figure in the paper
##
## From the package root:
##     Rscript run_all.R
##
## Everything is written to output/. Expected wall-clock time is roughly 20-40
## minutes on a 2023 laptop with the cached intermediates in data/precomputed/
## (the default). See README.md for how to regenerate those from scratch.
##
## The analysis is organised as six Quarto documents, one per section of the
## paper. Each is self-contained -- it loads 00_setup.R, the third-party code and
## the data, then writes its own outputs -- so you can render any one of them on
## its own, or open the one covering the section you care about. See
## docs/OUTPUT_MAP.md for which file produces which numbered exhibit.
## ---------------------------------------------------------------------------

if (!file.exists(".replication_root")) {
  stop("Run this from the replication package root directory.", call. = FALSE)
}

source(file.path("code", "00_setup.R"))

if (!requireNamespace("quarto", quietly = TRUE)) {
  stop("The 'quarto' R package is required. See code/install_dependencies.R")
}

started <- Sys.time()

## ---- The analysis ----------------------------------------------------------
## Rendered in order. Each document is independent, so the order matters only
## for the rendered HTML reading as a sequence.

ANALYSIS <- c(
  "01_descriptives.qmd"         = "Sections 3-4   descriptives and z-statistic plots",
  "02_zcurve_and_randomization.qmd" = "Sections 5.1-5.2  z-curve, p-curve, randomization",
  "03_caliper.qmd"              = "Section 5.3    caliper tests",
  "04_caliper_robustness.qmd"   = "Section C.3    caliper robustness",
  "05_mechanisms.qmd"           = "Section 5.4    mechanisms",
  "06_fdr_and_remedies.qmd"     = "Section 6.3    local false discovery rates"
)

for (i in seq_along(ANALYSIS)) {
  f <- names(ANALYSIS)[i]
  message(sprintf("\n== %d/%d  %-28s %s ==", i, length(ANALYSIS), f, ANALYSIS[[i]]))

  quarto::quarto_render(
    input       = file.path(CODE_DIR, f),
    output_file = sub("[.]qmd$", ".html", f),
    execute_dir = CODE_DIR
  )

  html <- sub("[.]qmd$", ".html", f)
  file.rename(file.path(CODE_DIR, html), file.path(OUTPUT_DIR, html))

  ## Quarto leaves a <name>_files/ directory of figure and library assets next
  ## to the source. The self-contained outputs we care about are already in
  ## output/, so clear it to keep code/ to just the source files.
  assets <- file.path(CODE_DIR, sub("[.]qmd$", "_files", f))
  if (dir.exists(assets)) unlink(assets, recursive = TRUE)
}

message("\nDone in ", round(difftime(Sys.time(), started, units = "mins"), 1),
        " minutes. Output is in ", OUTPUT_DIR)

## ---- Session record --------------------------------------------------------
writeLines(capture.output(sessionInfo()), file.path(OUTPUT_DIR, "sessionInfo.txt"))
