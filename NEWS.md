# yulabdoc 0.1.1

+ remove empty `href` attributes from rendered HTML, fixing the CRAN URL check
  ("Empty URL") for vignettes that use Quarto tabsets (2026-12-21, Mon)

# yulabdoc 0.1.0

+ initial version: a lightweight 'Quarto' theme for 'YuLab' packages (2026-12-20, Sun)
    - `yulabdoc::html` vignette engine applies the bundled `yulab.scss`, brand strip and footer at build time
    - `render()` renders non-vignette Quarto documents (e.g. `README.qmd`) with the same theme
