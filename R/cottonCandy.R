# ===================================================================
#  Tema cottonCandy: formato R Markdown + atalhos de ggplot
#  Cores e fontes do HTML: inst/themes/cottonCandy/theme.css
#  Cores e fontes dos plots: R/themes.R
# ===================================================================

#' cottonCandy: HTML report (sky blue and candy pink)
#'
#' Use in the YAML header: `output: grcthemes::cottonCandy`.
#' Layout: fixed header, main menu built from `#` headings, side menu built
#' from the `##` headings of the active section, body and fixed footer.
#'
#' @param header_img Background image for the header. NULL = theme default (none).
#' @param footer_img Background image for the footer. NULL = theme default (none).
#' @param logos Logos shown on the right of the header: image paths (in order) or
#'   a folder with `logo_*` files (colour) and `logo_white_*` files (white).
#'   NULL (default) or FALSE = no logos. TRUE = the files or folder set with
#'   `options(grcthemes.logos = "path/to/my/logos")` (e.g. in your `.Rprofile`),
#'   or two placeholder logos if that option is not set.
#' @param logo_chip TRUE puts logos on a light rounded badge (keeps original colours);
#'   FALSE shows the white versions directly on the header.
#' @param fonts Font combination for titles, text and accents, e.g. `"temporalis"`.
#'   NULL (default) = the theme's own fonts. See \code{\link{grc_fonts}} for the names.
#' @param intro_label Side-menu label for text placed before the first `##` of a section.
#' @param self_notes FALSE removes every `::: self` box from the HTML (version to share).
#' @param footer_author Name in the footer. NULL (default) = the `author` of the YAML,
#'   if there is one. `""` shows only the update time.
#' @param code_folding "none", "show" or "hide" (as in html_document). Per chunk:
#'   `class.source = "fold-show"` or `"fold-hide"`.
#' @param ggplot_defaults TRUE applies theme_cottonCandy() and the theme colours to all ggplots.
#' @param dev knitr graphics device. "ragg_png" is required for the theme fonts in plots.
#' @param download_dpi Resolution of the PNG downloaded by the camera button on each figure.
#'   NULL removes the buttons (smaller HTML). Per chunk: `download = FALSE`.
#' @param highlight Pandoc syntax highlighting style.
#' @param ... Passed to rmarkdown::html_document().
#' @export
cottonCandy <- function(header_img = NULL, footer_img = NULL, logos = NULL, logo_chip = TRUE,
                           fonts = NULL, intro_label = "Overview", self_notes = TRUE,
                           footer_author = NULL,
                           code_folding = c("none", "show", "hide"),
                           ggplot_defaults = TRUE, dev = "ragg_png", download_dpi = 300,
                           highlight = "tango", ...) {
  .grc_format("cottonCandy",
              header_img = header_img, footer_img = footer_img, logos = logos,
              logo_chip = logo_chip, fonts = fonts, intro_label = intro_label, self_notes = self_notes,
              footer_author = footer_author, code_folding = match.arg(code_folding),
              ggplot_defaults = ggplot_defaults, dev = dev, download_dpi = download_dpi,
              highlight = highlight, ...)
}

#' cottonCandy colours
#'
#' `cottonCandy_palette`: the 8 categorical colours (checked for colour blindness).
#' `cottonCandy_colors()`: hex codes by number (`cottonCandy_colors(3)`) or name
#' (`cottonCandy_colors("teal", "pink")`); with no arguments, the named palette.
#'
#' @param n Number of colours, or a colour name.
#' @param ... More colour names.
#' @export
cottonCandy_colors <- function(n = NULL, ...) .grc_colors(.grc_theme("cottonCandy"), n, ...)

#' @rdname cottonCandy_colors
#' @export
cottonCandy_palette <- .grc_themes$cottonCandy$palette

#' cottonCandy scales for ggplot2
#'
#' Discrete: `scale_colour_cottonCandy()`, `scale_fill_cottonCandy()` (up to 8 groups).
#' Continuous: `scale_colour_cottonCandy_c()`, `scale_fill_cottonCandy_c()` with
#' `palette = "seq"` (pale to dark blue) or `"div"` (blue - white - pink,
#' e.g. differences; set `midpoint`).
#'
#' @param ... Passed to the ggplot2 scale.
#' @param palette "seq" or "div".
#' @param midpoint Centre of the diverging scale.
#' @param reverse Reverse colour order.
#' @param aesthetics Aesthetics affected.
#' @export
scale_colour_cottonCandy <- function(..., reverse = FALSE, aesthetics = "colour") {
  .grc_scale_d(.grc_theme("cottonCandy"), ..., reverse = reverse, aesthetics = aesthetics)
}

#' @rdname scale_colour_cottonCandy
#' @export
scale_color_cottonCandy <- scale_colour_cottonCandy

#' @rdname scale_colour_cottonCandy
#' @export
scale_fill_cottonCandy <- function(..., reverse = FALSE, aesthetics = "fill") {
  .grc_scale_d(.grc_theme("cottonCandy"), ..., reverse = reverse, aesthetics = aesthetics)
}

#' @rdname scale_colour_cottonCandy
#' @export
scale_colour_cottonCandy_c <- function(palette = c("seq", "div"), ..., midpoint = 0,
                                      reverse = FALSE, aesthetics = "colour") {
  .grc_scale_c(.grc_theme("cottonCandy"), match.arg(palette), ..., midpoint = midpoint,
               reverse = reverse, aesthetics = aesthetics)
}

#' @rdname scale_colour_cottonCandy
#' @export
scale_color_cottonCandy_c <- scale_colour_cottonCandy_c

#' @rdname scale_colour_cottonCandy
#' @export
scale_fill_cottonCandy_c <- function(palette = c("seq", "div"), ..., midpoint = 0,
                                    reverse = FALSE, aesthetics = "fill") {
  .grc_scale_c(.grc_theme("cottonCandy"), match.arg(palette), ..., midpoint = midpoint,
               reverse = reverse, aesthetics = aesthetics)
}

#' cottonCandy ggplot2 theme
#'
#' Near-white background, League Spartan titles, Libre Baskerville italic subtitle and
#' caption, Lato text. Fonts ship with the package and work with the ragg device
#' (default inside the report; in RStudio: Tools > Global Options > General >
#' Graphics > Backend: AGG). Use `fonts = FALSE` on devices without support.
#'
#' @param base_size Base font size.
#' @param grid Grid lines: "xy", "y", "x" or "none".
#' @param legend Legend position.
#' @param fonts TRUE = the theme fonts; FALSE = the device default; or the name of a
#'   font combination from \code{\link{grc_fonts}}, e.g. `"temporalis"`.
#' @export
theme_cottonCandy <- function(base_size = 12, grid = c("xy", "y", "x", "none"),
                             legend = "bottom", fonts = TRUE) {
  .grc_ggtheme(.grc_theme("cottonCandy"), base_size = base_size,
               grid = match.arg(grid), legend = legend, fonts = fonts)
}
