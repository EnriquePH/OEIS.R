# SPDX-License-Identifier: MIT
# Organization: MathOpenTools
# Copyright (c) 2017 Enrique Pérez Herrero
# test_OEIS_web_url

test_that("OEIS_web_url license parameter is FALSE as default", {
  testthat::expect_equal(OEIS_web_url(), OEIS_web_url(license = FALSE))
})
