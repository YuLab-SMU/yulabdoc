weave_yulab <- function(file, driver, syntax, encoding = "", quiet = FALSE, ...) {
  quarto::quarto_render(
    input = file,
    output_format = "html",
    metadata = yulab_metadata(),
    quiet = isTRUE(quiet)
  )
  output <- sub("[.]qmd$", ".html", file)
  fix_empty_hrefs(output)
  invisible(output)
}

tangle_yulab <- function(file, ..., encoding = "UTF-8", quiet = FALSE) {
  knitr::purl(file, ..., encoding = encoding, quiet = quiet)
}

.onLoad <- function(libname, pkgname) {
  tools::vignetteEngine(
    "html",
    weave = weave_yulab,
    tangle = tangle_yulab,
    pattern = "[.]qmd$",
    package = pkgname
  )
}
