test_that("theme assets are bundled", {
  theme <- yulabdoc::yulab_theme_path()
  expect_true(file.exists(theme))
  expect_true(grepl("yulab.scss$", theme))

  brand <- system.file("quarto", "brand.html", package = "yulabdoc")
  footer <- system.file("quarto", "footer.html", package = "yulabdoc")
  expect_true(nzchar(brand) && file.exists(brand))
  expect_true(nzchar(footer) && file.exists(footer))

  brand_lines <- readLines(brand, warn = FALSE)
  footer_lines <- readLines(footer, warn = FALSE)
  expect_true(any(grepl("YuLab", brand_lines, fixed = TRUE)))
  expect_true(any(grepl("yulab-smu.top", footer_lines, fixed = TRUE)))
})

test_that("the html vignette engine is registered", {
  eng <- tools::vignetteEngine("html", package = "yulabdoc")
  expect_equal(eng$package, "yulabdoc")
  expect_equal(eng$pattern, "[.]qmd$")
})

test_that("empty href attributes are removed from rendered HTML", {
  html <- tempfile(fileext = ".html")
  on.exit(unlink(html), add = TRUE)
  writeLines(c(
    "<a class=\"nav-link\" href>Tab</a>",
    "<a href=\"\">Empty</a>",
    "<a href=\"https://example.org\">Link</a>"
  ), html)

  yulabdoc:::fix_empty_hrefs(html)
  txt <- paste(readLines(html, warn = FALSE), collapse = "\n")

  expect_false(grepl("href>", txt, fixed = TRUE))
  expect_false(grepl("href=\"\"", txt, fixed = TRUE))
  expect_true(grepl("href=\"https://example.org\"", txt, fixed = TRUE))
})

test_that("render() applies the YuLab theme", {
  skip_on_cran()
  skip_if_not_installed("quarto")
  qp <- tryCatch(quarto::quarto_path(), error = function(e) NULL)
  skip_if(is.null(qp) || !nzchar(qp))

  dir <- tempfile("yulabdoc-test-")
  dir.create(dir)
  on.exit(unlink(dir, recursive = TRUE), add = TRUE)

  qmd <- file.path(dir, "demo.qmd")
  writeLines(c(
    "---",
    "title: demo",
    "---",
    "",
    "Hello"
  ), qmd)

  yulabdoc::render(qmd, quiet = TRUE)

  html <- sub("[.]qmd$", ".html", qmd)
  expect_true(file.exists(html))
  txt <- paste(readLines(html, warn = FALSE), collapse = "\n")
  expect_true(grepl("yl-brand", txt, fixed = TRUE))
  expect_true(grepl("yulab-smu.top", txt, fixed = TRUE))
  expect_true(grepl("2f6db5|%232f6db5", txt))
})
