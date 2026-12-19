# SPDX-License-Identifier: MIT
# Organization: MathOpenTools
# Copyright (c) 2023 Enrique Pérez Herrero
# test_OEIS_status

skip_if_oeis_unreachable()

id_status <- "A000108"

test_that("OEIS_status works", {
  testthat::expect_equal(OEIS_status(id_status), "approved")
})
