# SPDX-License-Identifier: MIT
# Organization: MathOpenTools
# Copyright (c) 2023 Enrique Pérez Herrero
# OEIS_download_bfile.R

skip_if_oeis_unreachable()

id <- "A102030"
destpath <- "."

download_delete <- function(ID, destpath) {
  code <- OEIS_download_bfile(ID,
                              destpath,
                              quiet = TRUE)
  if (code == 0) {
    file.remove(paste0(destpath, "/", OEIS_bfile_url(ID)))
  }
  code
}

test_that("OEIS_download_bfile works", {
  testthat::expect_equal(download_delete(id, destpath), 0)
})
