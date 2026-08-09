## ---------------------------------------------------------------------------
## 00_setup.R -- paths, packages, and export helpers
##
## Every other script in this package starts with
##     source("<...>/code/00_setup.R")
## so this file is the single place where directories and helper functions are
## defined. It can be sourced from any working directory inside the package.
## ---------------------------------------------------------------------------

## ---- 1. Locate the package root -------------------------------------------
## Walks up from the current directory until it finds the `.replication_root`
## sentinel file that sits at the top of this package.

find_replication_root <- function(start = getwd()) {
  path <- normalizePath(start, mustWork = TRUE)
  repeat {
    if (file.exists(file.path(path, ".replication_root"))) return(path)
    parent <- dirname(path)
    if (identical(parent, path)) {
      stop("Could not find '.replication_root'. Set the working directory to ",
           "the replication package root and try again.", call. = FALSE)
    }
    path <- parent
  }
}

ROOT       <- find_replication_root()
CODE_DIR   <- file.path(ROOT, "code")
DATA_DIR   <- file.path(ROOT, "data")
PRECOMP_DIR<- file.path(DATA_DIR, "precomputed")
OUTPUT_DIR <- file.path(ROOT, "output")
TABLE_DIR  <- file.path(OUTPUT_DIR, "tables")
FIGURE_DIR <- file.path(OUTPUT_DIR, "figures")
DERIVED_DIR<- file.path(OUTPUT_DIR, "derived")

## Output subdirectories. Most are created on demand by export_tab()/export_fig(),
## but a few are written to by base-graphics devices (jpeg(), pdf()) that will
## not create a missing directory, so they are all made up front.
.out_dirs <- c(
  OUTPUT_DIR, TABLE_DIR, FIGURE_DIR, DERIVED_DIR,
  file.path(FIGURE_DIR, "zcurve"),
  file.path(FIGURE_DIR, "fstat"),
  file.path(FIGURE_DIR, "share"),
  file.path(TABLE_DIR, "randomization_test"),
  file.path(TABLE_DIR, "randomization_test", "fstat"),
  file.path(TABLE_DIR, "randomization_test", "robustness", "random"),
  file.path(TABLE_DIR, "randomization_test", "robustness", "sampling_uncertainty")
)
for (d in .out_dirs) if (!dir.exists(d)) dir.create(d, recursive = TRUE)

## ---- 2. Reproducibility settings ------------------------------------------
## Several analyses resample (randomization tests, bootstrap CIs, z-curve).
## SEED is used wherever randomness enters.

SEED <- 2024
set.seed(SEED)

options(stringsAsFactors = FALSE)

## ---- 3. Packages -----------------------------------------------------------
## See code/install_dependencies.R to install these. Loading is deliberately
## explicit so a missing package fails loudly rather than half-way through a
## four-thousand-line analysis.

.required <- c(
  "tidyverse", "ggplot2", "gridExtra", "patchwork", "gt", "xtable", "rio",
  "broom", "broom.mixed", "purrr", "dplyr", "tidyr", "stringr", "zoo",
  "fixest", "lme4", "lmtest", "sandwich", "car", "marginaleffects",
  "zcurve", "poibin", "locfdr", "qvalue", "fuzzySim", "ivDiag"
)

.missing <- .required[!vapply(.required, requireNamespace, logical(1), quietly = TRUE)]
if (length(.missing)) {
  stop("Missing packages: ", paste(.missing, collapse = ", "),
       "\nRun: source(file.path(CODE_DIR, 'install_dependencies.R'))", call. = FALSE)
}

suppressPackageStartupMessages({
  library(tidyverse)
  library(ggplot2)
  library(gridExtra)
  library(patchwork)
  library(fixest)
  library(xtable)
})

## ---- 4. Export helpers -----------------------------------------------------
## These reproduce the three helpers the authors used from their personal
## `causalverse` package (github.com/mikenguyen13/causalverse). They are inlined
## here so the package has no dependency on a non-CRAN package. Behaviour is
## identical except that the date-stamped `archive/` copies are not written,
## which keeps repeated runs byte-comparable.

ama_theme <- function(base_size = 16,
                      base_family = "sans",
                      title_size = ggplot2::rel(1.2),
                      axis_title_size = ggplot2::rel(1.2),
                      legend_title_size = ggplot2::rel(0.6),
                      legend_text_size = ggplot2::rel(0.6),
                      axis_text_size = ggplot2::rel(1),
                      ...) {
  ggplot2::theme_bw(base_size = base_size, base_family = base_family) +
    ggplot2::theme(
      panel.grid.major = ggplot2::element_blank(),
      panel.grid.minor = ggplot2::element_blank(),
      panel.border     = ggplot2::element_blank(),
      line             = ggplot2::element_line(),
      text             = ggplot2::element_text(),
      legend.title     = ggplot2::element_text(size = legend_title_size, face = "bold"),
      legend.text      = ggplot2::element_text(size = legend_text_size),
      legend.background= ggplot2::element_rect(color = "black"),
      plot.title       = ggplot2::element_text(size = title_size, face = "bold",
                                               hjust = 0.5,
                                               margin = ggplot2::margin(b = 15)),
      plot.margin      = ggplot2::unit(c(1, 1, 1, 1), "cm"),
      plot.caption     = ggplot2::element_text(hjust = 0),
      axis.line        = ggplot2::element_line(colour = "black", linewidth = 0.8),
      axis.ticks       = ggplot2::element_line(),
      axis.title.x     = ggplot2::element_text(size = axis_title_size, face = "bold"),
      axis.title.y     = ggplot2::element_text(size = axis_title_size, face = "bold"),
      axis.text.y      = ggplot2::element_text(size = axis_text_size),
      axis.text.x      = ggplot2::element_text(size = axis_text_size),
      ...
    )
}

nice_tab <- function(data, digit_decimal = 2) {
  as.data.frame(lapply(data, function(x) {
    if (is.numeric(x)) round(x, digits = digit_decimal) else x
  }))
}

export_tab <- function(table, filename, filepath = TABLE_DIR,
                       caption = NULL, size = "small", ...) {
  if (!dir.exists(filepath)) dir.create(filepath, recursive = TRUE)

  xtable_obj <- xtable::xtable(table, caption = caption,
                               label = paste0("table:", filename))

  sanitize_custom <- function(text) {
    ifelse(text %in% colnames(table), paste0("\\textbf{", text, "}"), text)
  }

  tex <- file.path(filepath, paste0(filename, ".tex"))
  if (file.exists(tex)) file.remove(tex)

  rio::export(table, file.path(filepath, paste0(filename, ".xlsx")))

  tex_lines <- capture.output(print(xtable_obj, type = "latex",
                                    caption.placement = "top",
                                    include.rownames = FALSE,
                                    size = size,
                                    sanitize.text.function = sanitize_custom, ...))

  ## xtable prefixes every table with two comment lines:
  ##     % latex table generated in R 4.4.3 by xtable 1.8-4 package
  ##     % Wed Sep 24 11:02:17 2025
  ## The second is a wall-clock timestamp, so leaving it in means every run of
  ## the pipeline rewrites all 43 .tex files even when no number has changed --
  ## which buries a real change in a hundred spurious ones. Both lines are
  ## dropped so that reruns are byte-stable. Nothing is lost: `sessionInfo()`,
  ## written to output/sessionInfo.txt by run_all.R, records the R and package
  ## versions in far more detail than the stamp did.
  tex_lines <- tex_lines[cumsum(!grepl("^%", tex_lines)) > 0]

  writeLines(tex_lines, tex)
  invisible(tex)
}

export_fig <- function(figure, filename, filepath = FIGURE_DIR,
                       width = 7, height = 7) {
  if (!dir.exists(filepath)) dir.create(filepath, recursive = TRUE)
  for (fmt in c("pdf", "jpg")) {
    ggplot2::ggsave(filename = file.path(filepath, paste0(filename, ".", fmt)),
                    plot = figure, device = fmt, dpi = 800,
                    width = width, height = height)
  }
  invisible(NULL)
}

## ---- 5. Data loaders -------------------------------------------------------
## `articles` is the test-level analysis file (one row per reported statistical
## test). `articles_author_lv` expands it to test x author. See docs/CODEBOOK.md.

load_articles <- function() readRDS(file.path(DATA_DIR, "articles.rds"))
load_articles_author_lv <- function() readRDS(file.path(DATA_DIR, "articles_author_lv.rds"))

message("Replication package root: ", ROOT)
