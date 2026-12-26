#' Path to the YuLab Quarto theme
#'
#' The theme is a single SCSS file built on top of Quarto's `cosmo` theme. It
#' is bundled with the package and can be used directly in a Quarto document
#' with `theme: [cosmo, <path>]`, although most documents will not need it:
#' the `yulabdoc::html` vignette engine and [render()] apply it automatically.
#'
#' @return A character scalar giving the path to the bundled theme.
#' @export
#' @examples
#' yulab_theme_path()
yulab_theme_path <- function() {
  system.file("quarto", "yulab.scss", package = "yulabdoc", mustWork = TRUE)
}

yulab_brand_path <- function() {
  system.file("quarto", "brand.html", package = "yulabdoc", mustWork = TRUE)
}

yulab_footer_path <- function() {
  system.file("quarto", "footer.html", package = "yulabdoc", mustWork = TRUE)
}

yulab_metadata <- function() {
  list(
    format = list(
      html = list(
        theme = list("cosmo", yulab_theme_path()),
        "embed-resources" = TRUE,
        "include-before-body" = yulab_brand_path(),
        "include-after-body" = yulab_footer_path()
      )
    )
  )
}

# Quarto's tabset navigation is emitted as `<a ... href>` with an empty href.
# CRAN's URL check reads every `<a href>` and reports the empty value as
# "Empty URL", so drop empty href attributes from rendered documents.
fix_empty_hrefs <- function(file) {
  if (!file.exists(file)) {
    return(invisible(file))
  }
  txt <- paste(readLines(file, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  fixed <- gsub(
    "(<a\\b[^>]*?)\\s+href(?:\\s*=\\s*(?:\"[\\s]*\"|'[\\s]*'))?(?=[\\s>])",
    "\\1",
    txt,
    perl = TRUE
  )
  if (!identical(fixed, txt)) {
    writeLines(fixed, file, useBytes = TRUE)
  }
  invisible(file)
}

#' Render a Quarto document with the YuLab theme
#'
#' Use this for Quarto documents that are not package vignettes, such as
#' `README.qmd`. Package vignettes should use the `yulabdoc::html` vignette
#' engine instead, which applies the same theme during `R CMD build`.
#'
#' The theme, brand strip, footer and `embed-resources` are supplied as
#' metadata, so the document's front matter only needs its title and any
#' regular Quarto options such as `toc: true`.
#'
#' @param input Path to a Quarto document or a directory. Passed to
#'   [quarto::quarto_render()].
#' @param ... Further arguments passed to [quarto::quarto_render()], for
#'   example `execute = FALSE`.
#' @param metadata An optional metadata list merged over the YuLab defaults.
#' @param quiet Passed to [quarto::quarto_render()].
#'
#' @return Invisibly `NULL`; the rendered document is written next to `input`.
#' @export
render <- function(input = ".", ..., metadata = NULL, quiet = TRUE) {
  meta <- yulab_metadata()
  if (!is.null(metadata)) {
    meta <- utils::modifyList(meta, metadata)
  }
  quarto::quarto_render(
    input = input,
    output_format = "html",
    metadata = meta,
    quiet = quiet,
    ...
  )
  outputs <- if (dir.exists(input)) {
    list.files(input, pattern = "[.]html$", full.names = TRUE)
  } else {
    sub("[.][qQ][mM][dD]$", ".html", input)
  }
  for (out in outputs) {
    fix_empty_hrefs(out)
  }
  invisible(NULL)
}
