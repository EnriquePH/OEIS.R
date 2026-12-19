# SPDX-License-Identifier: MIT
# Organization: MathOpenTools
# Copyright (c) 2017 Enrique Pérez Herrero
# A000055_

skip_if_oeis_unreachable()

id_no_extensions <- "A000055"

test_that("OEIS_extensions returns NULL in a sequence without extensions", {
  testthat::expect_equal(id_no_extensions %>%
                           OEIS_extensions, NULL)
})
