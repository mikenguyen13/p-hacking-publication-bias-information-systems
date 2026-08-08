## ---------------------------------------------------------------------------
## install_dependencies.R -- install every package this replication package uses
##
##   Rscript code/install_dependencies.R
##
## This installs whatever versions are current. For the versions that produced
## the paper, use `renv::restore()` against renv.lock instead -- in particular
## marginaleffects must be 0.26.0 or older, or Table 5 cannot be produced.
##
## All packages are on CRAN except qvalue, which is on Bioconductor. Nothing is
## installed from GitHub: the helper functions the authors originally called
## from their personal `causalverse` package are inlined in 00_setup.R.
## ---------------------------------------------------------------------------

repos <- "https://cloud.r-project.org"

cran <- c(
  ## data handling and plotting
  "tidyverse", "ggplot2", "gridExtra", "patchwork", "zoo", "gt", "xtable",
  "rio", "writexl",
  ## modelling
  "fixest", "lme4", "lmtest", "sandwich", "car", "marginaleffects",
  "broom", "broom.mixed",
  ## p-hacking / publication-bias toolkits
  "zcurve", "poibin", "locfdr", "fuzzySim", "ivDiag",
  ## required by the Elliott, Kudrin & Wuthrich test suite (third_party/)
  "fdrtool", "pracma", "gdata", "spatstat", "rddensity", "NlcOptim",
  ## rendering
  "knitr", "rmarkdown", "quarto"
)

missing <- cran[!vapply(cran, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) {
  message("Installing from CRAN: ", paste(missing, collapse = ", "))
  install.packages(missing, repos = repos)
} else {
  message("All CRAN packages already installed.")
}

## qvalue (Bioconductor) -- used for the pi0 estimates behind the calibrated
## p-value thresholds.
if (!requireNamespace("qvalue", quietly = TRUE)) {
  if (!requireNamespace("BiocManager", quietly = TRUE)) {
    install.packages("BiocManager", repos = repos)
  }
  BiocManager::install("qvalue", ask = FALSE, update = FALSE)
}

still_missing <- c(cran, "qvalue")
still_missing <- still_missing[!vapply(still_missing, requireNamespace, logical(1), quietly = TRUE)]
if (length(still_missing)) {
  stop("Could not install: ", paste(still_missing, collapse = ", "))
}
message("All dependencies available.")
