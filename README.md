# yulabdoc

A lightweight Quarto theme for YuLab packages: one SCSS file built on
Quarto's `cosmo`, a brand strip, and a footer. A package opts in by using the
vignette engine — no theme files are copied into the package.

## Vignettes

In the vignette front matter:

```yaml
---
title: "ggtangle: Draw Network with Data"
format:
  html:
    toc: true
vignette: >
  %\VignetteIndexEntry{ggtangle introduction}
  %\VignetteEngine{yulabdoc::html}
  %\VignetteEncoding{UTF-8}
---
```

and in `DESCRIPTION`:

```text
VignetteBuilder: yulabdoc
Suggests: yulabdoc
```

The engine supplies the theme, brand strip, footer and `embed-resources: true`
at build time. Do not set `theme:` or `css:` in these vignettes; other Quarto
options such as `toc`, `fig-width` and `fig-cap` work as usual.

## Other Quarto documents

`README.qmd`, websites and other documents outside the vignette build can use
the same theme through:

```r
yulabdoc::render("README.qmd")
```

## Exports

- `yulabdoc::html` — vignette engine (used as `%\VignetteEngine{yulabdoc::html}`)
- `render()` — render a Quarto document with the theme
- `yulab_theme_path()` — path to the bundled `yulab.scss`
