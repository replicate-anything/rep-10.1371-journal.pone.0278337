test_that("baked tab_1 artifact exists in outputs/", {
  root <- normalizePath(file.path(testthat::test_path(".."), ".."), winslash = "/", mustWork = FALSE)
  tab_path <- file.path(root, "outputs", "tab_1.html")
  skip_if_not(file.exists(tab_path), "bake outputs/tab_1.html")

  html <- paste(readLines(tab_path, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  expect_gt(nchar(html), 100L)
  expect_true(grepl("<table", html, ignore.case = TRUE))
})

test_that("yaml-named analysis source is readable for fig_1", {
  root <- normalizePath(file.path(testthat::test_path(".."), ".."), winslash = "/", mustWork = FALSE)
  path <- file.path(root, "R", "make_figure_1.R")
  expect_true(file.exists(path))
  lines <- readLines(path, warn = FALSE)
  expect_true(any(grepl("make_figure_1", lines, fixed = TRUE)))
})
