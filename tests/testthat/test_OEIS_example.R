# SPDX-License-Identifier: MIT
# Organization: MathOpenTools
# Copyright (c) 2017 Enrique Pérez Herrero
# A100623: Erroneous version of A005649.

skip_if_oeis_unreachable()

id_no_examples <- "A100623"

id_examples <- "A105805"
seq <- OEIS_example(id_examples)
internal_format <- OEIS_internal_format(id_examples)
xml <- OEIS_xml(id_examples)

test_that("OEIS_example returns NULL in a sequence without examples", {
  testthat::expect_equal(id_no_examples %>% OEIS_example, NULL)
})

test_that("OEIS_example id equals OEIS_example internal format", {
  testthat::expect_equal(id_examples %>% OEIS_example,
                         internal_format %>% OEIS_example)
})

test_that("OEIS_example id equals OEIS_example xml", {
  testthat::expect_equal(id_examples %>% OEIS_example,
                         xml %>% OEIS_example)
})
