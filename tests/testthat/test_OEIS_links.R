# SPDX-License-Identifier: MIT
# Organization: MathOpenTools
# Copyright (c) 2023 Enrique Pérez Herrero
# test OEIS_links

skip_if_oeis_unreachable()

id <- "A105805"
internal_format <- OEIS_internal_format(id)
seq <- OEIS_sequence(id)

test_that("OEIS_links from internal format and id", {
  testthat::expect_equal(OEIS_links(internal_format), OEIS_links(id))
})

test_that("OEIS_links from sequence and id", {
  testthat::expect_equal(OEIS_links(seq), OEIS_links(id))
})
