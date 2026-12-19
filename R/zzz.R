# SPDX-License-Identifier: MIT
# Organization: MathOpenTools
# Copyright (c) 2017 Enrique Pérez Herrero

.onAttach <- function(libname, pkgname) {
  if (interactive()) {
    total <- try(OEIS_total_sequences(), silent = TRUE)
    if (!inherits(total, "try-error") && !is.na(total)) {
      packageStartupMessage("Welcome to OEIS.R!\n",
                            "The OEIS currently contains ", total,
                            " sequences.")
    } else {
      packageStartupMessage("Welcome to OEIS.R!")
    }
  }
}
