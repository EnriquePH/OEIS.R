# SPDX-License-Identifier: MIT
# Organization: MathOpenTools
# Copyright (c) 2017 Enrique Pérez Herrero

#' Convert character(0) or list() into NULL
#'
#' Auxiliary internal function.
#' @param x A character
#'
#' @return x or NULL
#'
char0toNULL <- function(x) {
  if (identical(x, character(0))) {
    x <- NULL
  }
  if (identical(x, list())) {
    x <- NULL
  }
  x
}
