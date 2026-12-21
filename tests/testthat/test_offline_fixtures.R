# SPDX-License-Identifier: MIT
# Organization: MathOpenTools
# Copyright (c) 2026 Enrique Pérez Herrero
# Offline tests on saved copies of two OEIS entries (fixtures/, CC BY-SA
# 4.0, The OEIS Foundation): the HTML page (OEIS_xml methods) and the
# internal text format (OEIS_internal methods). OEIS_url and OEIS_web_url
# are mocked to return the local files, so the character and OEIS_ID
# methods run their whole path without oeis.org.

fixture <- function(name) test_path("fixtures", name)

xml_of <- function(id) {
  x <- xml2::read_html(fixture(paste0(id, ".html")))
  class(x) <- append(class(x), "OEIS_xml")
  x
}

local_oeis_files <- function(env = parent.frame()) {
  local_mocked_bindings(
    OEIS_url = function(ID, text = FALSE) {
      fixture(paste0(ID, if (isTRUE(text)) ".txt" else ".html"))
    },
    .env = env
  )
}

test_that("OEIS_xml accessors read a full entry (A000930)", {
  x <- xml_of("A000930")
  expect_equal(OEIS_author(x), "N. J. A. Sloane")
  expect_null(OEIS_date(x))  # its author line has no date
  expect_length(OEIS_comments(x), 45)
  expect_match(OEIS_comments(x)[1], "14th-century Indian mathematician")
  expect_length(OEIS_example(x), 2)
  expect_match(OEIS_extensions(x), "Name expanded by N. J. A. Sloane")
  expect_equal(OEIS_formerly(x), c("M0571", "N0207"))
  expect_length(OEIS_formula(x), 17)
  expect_equal(OEIS_formula(x)[1],
               "G.f.: 1/(1-x-x^3). - Simon Plouffe in his 1992 dissertation")
  expect_true(all(c("nonn", "easy") %in% OEIS_keywords(x)))
  expect_length(OEIS_links(x), 85)
  expect_length(OEIS_mathematica(x), 9)
  expect_equal(OEIS_offset(x), c("0", "4"))
  expect_equal(head(OEIS_terms(x), 6), c("1", "1", "1", "2", "3", "4"))
})

test_that("OEIS_xml accessors handle one-line and missing sections (A105805)", {
  x <- xml_of("A105805")
  expect_equal(OEIS_author(x), "Wolfdieter Lang")
  expect_equal(OEIS_date(x), as.Date("2005-04-28"))
  expect_length(OEIS_comments(x), 4)
  expect_length(OEIS_formula(x), 1)  # a single line is a vector, not an error
  expect_length(OEIS_links(x), 4)
  expect_null(OEIS_mathematica(x))
  expect_null(OEIS_formerly(x))
  expect_true(all(c("sign", "easy") %in% OEIS_keywords(x)))
  expect_equal(OEIS_offset(x), c("1", "4"))
})

test_that("character and OEIS_ID methods go through OEIS_url", {
  local_oeis_files()
  expect_equal(OEIS_formerly("A000930"), c("M0571", "N0207"))
  expect_equal(OEIS_offset("A000930"), OEIS_offset(xml_of("A000930")))
  expect_equal(head(OEIS_terms("A000930"), 3), c("1", "1", "1"))
  expect_true(length(OEIS_comments("A105805")) >= 4)
  expect_null(OEIS_mathematica("A105805"))
  expect_true(length(OEIS_mathematica("A000930")) >= 1)
  expect_true(length(OEIS_extensions("A105805")) >= 1)
  id <- OEIS_check("A000930")
  expect_equal(as.character(OEIS_ID(id)), "A000930")
})

test_that("OEIS_internal accessors read the text format", {
  local_oeis_files()
  int <- OEIS_internal_format("A000930")
  expect_s3_class(int, "OEIS_internal")
  expect_equal(as.character(OEIS_ID(int)), "A000930")
  expect_true(length(OEIS_cf(int)) > 0)
  expect_true(all(grepl("^A\\d{6}$", OEIS_cf(int))))
  expect_true(length(OEIS_seqs_in_context(int)) > 0)
  expect_true(length(OEIS_seqs_adjacent(int)) > 0)
  expect_equal(OEIS_cf("A000930"), OEIS_cf(int))
  expect_equal(OEIS_seqs_in_context("A000930"), OEIS_seqs_in_context(int))
  expect_equal(OEIS_seqs_adjacent("A000930"), OEIS_seqs_adjacent(int))
  expect_true(is.character(OEIS_status(int)) || is.null(OEIS_status(int)))
  expect_match(OEIS_author(int), "Sloane")
  expect_null(OEIS_date(int))
  expect_equal(OEIS_date(OEIS_internal_format("A105805")),
               as.Date("2005-04-28"))
})

test_that("OEIS_total_sequences reads the count or warns", {
  local_mocked_bindings(OEIS_web_url = function(license = FALSE)
    fixture("home.html"))
  expect_equal(OEIS_total_sequences(), 391234L)
  local_mocked_bindings(OEIS_web_url = function(license = FALSE)
    fixture("home-sin-total.html"))
  expect_warning(n <- OEIS_total_sequences(), "Could not find")
  expect_identical(n, NA_integer_)
  local_mocked_bindings(OEIS_web_url = function(license = FALSE)
    fixture("no-existe.html"))
  expect_warning(n <- OEIS_total_sequences(), "Unable to connect")
  expect_identical(n, NA_integer_)
})

test_that("OEIS_bfile reads a bfile with readr, keeping big terms exact", {
  path <- test_path("fixtures", "b999999.txt")
  local_mocked_bindings(OEIS_bfile_url = function(ID, URL = FALSE)
    if (URL) path else "b999999.txt")
  bf <- OEIS_bfile(OEIS_ID("A999999"))
  expect_s3_class(bf, "OEIS_bfile")
  expect_s3_class(bf$data, "data.frame")
  expect_false(inherits(bf$data, "tbl_df"))
  expect_equal(names(bf$data), c("n", "A999999"))
  expect_type(bf$data$n, "integer")
  expect_equal(bf$data$n, 0:4)
  expect_equal(bf$data$A999999[5], "123456789012345678901234567890")
  expect_equal(c(bf$min_n, bf$max_n), c(0L, 4L))
  expect_length(bf$comments, 2)
  expect_equal(bf$bfile_name, "b999999.txt")
})
