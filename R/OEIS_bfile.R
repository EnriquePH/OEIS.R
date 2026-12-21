# SPDX-License-Identifier: MIT
# Organization: MathOpenTools
# Copyright (c) 2017 Enrique Pérez Herrero

#  OEIS_bfile
#' S3 class constructor for `bfile` data.
#'
#' A `bfile` is a text formatted file that provides many more terms of a
#' sequence than the typical fifty to eighty terms that can be shown in the main
#' sequence entry.
#' @param ID A character string or an object of the class `OEIS_ID`
#'
#' @details The file is read with **readr**, which is much faster than
#'   `utils::read.table()` on large `bfile`s.
#' @md
#' @return A S3 object of the class `OEIS_bfile` with the following structure:
#' * __bfile_name__: Name of `bfile`.
#' * __bfile_url__: Url to `bfile` in the OEIS server.
#' * __min_n__:  Minimum `n` position of the first term for available
#'   values of the sequence.
#' * __max_n__:  Maximum `n` position of the last term for available
#'   values of the sequence.
#' * __comments__: Text comments included into the `bfile`
#' * __data__: A data frame including all data within the `bfile` with two
#'  columns: __n__ and other named as the sequence `ID` including sequence
#'  values for __a(n)__.
#' @seealso * [OEIS_bfile_url()]
#' @seealso * [OEIS_sequence()]
#' @seealso * [OEIS_check()]
#' @seealso * [OEIS_download_bfile()]
#'
#' @examples
#' \dontrun{
#' id <- "A000056"
#' OEIS_bfile(id)
#' }
#'
#' @export
OEIS_bfile <- function(ID) {
  UseMethod("OEIS_bfile", ID)
}

#' @method OEIS_bfile character
#' @export
OEIS_bfile.character <- function(ID) {
  ID %>%
    OEIS_check %>%
    OEIS_bfile
}

#' @method OEIS_bfile OEIS_ID
#' @export
OEIS_bfile.OEIS_ID <- function(ID) {
  . <- NULL
  bfile_url <- OEIS_bfile_url(ID, URL = TRUE)
  text <- readr::read_file(bfile_url)
  # Comment lines are kept apart; readr skips them and the blank lines
  comments <- regmatches(text,
                         gregexpr("(?m)^[^\n]*#[^\n]*", text, perl = TRUE)) %>%
    unlist %>%
    sub("\r$", "", .) %>%
    char0toNULL
  data <- readr::read_table(I(text),
                            col_names = c("n", ID),
                            col_types = "ic",
                            comment = "#",
                            progress = FALSE) %>%
    as.data.frame(stringsAsFactors = FALSE)
  min_n <- min(data["n"])
  max_n <- max(data["n"])
  # S3 class
  structure(list(bfile_name = OEIS_bfile_url(ID),
                 bfile_url = OEIS_bfile_url(ID, TRUE),
                 min_n = min_n,
                 max_n = max_n,
                 comments = comments,
                 data = data),
            class = c("OEIS_bfile"))
}
