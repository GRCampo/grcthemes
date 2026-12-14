# ===================================================================
#  Formato GRC_report: mesmo layout e fontes do GRC_greenOlive, com a
#  paleta escolhida no YAML (opcao `palette`). Cores: R/palette.R
# ===================================================================

#' GRC_report: HTML report with a colour palette chosen in the YAML
#'
#' Same layout, fonts and options as \code{\link{GRC_greenOlive}}, plus `palette`:
#' \preformatted{
#' output:
#'   grcthemes::GRC_report:
#'     palette: Zebrasoma_velifer
#' }
#'
#' @section Palettes:
#' Besides the default `"greenOlive"`, every palette of the
#' \href{https://github.com/nschiett/fishualize}{fishualize} package works. List them
#' with `fishualize::fish_palettes()` and preview one with
#' `fishualize::fishualize("Zebrasoma_velifer")`.
#'
#' Plots use the original fish colours, interpolated to the number of groups as
#' in fishualize. The page uses shades derived from them, darkened or lightened
#' where needed to keep the text readable.
#'
#' These are the defaults for every ggplot in the report. Functions with
#' `greenOlive` in the name (`theme_greenOlive()`, `scale_fill_greenOlive()`, ...)
#' always give the green colours; to set a fish scale by hand use
#' `fishualize::scale_fill_fish()` and related functions.
#'
#' @param palette `"greenOlive"` (default) or the name of a fishualize palette.
#' @inheritParams GRC_greenOlive
#' @param ggplot_defaults TRUE applies the ggplot theme and the palette colours to all ggplots.
#' @examples
#' head(fishualize::fish_palettes())
#' \dontrun{
#' rmarkdown::render("report.Rmd", grcthemes::GRC_report(palette = "Zebrasoma_velifer"))
#' }
#' @export
GRC_report <- function(palette = "greenOlive",
                       header_img = NULL, footer_img = NULL, logos = NULL, logo_chip = TRUE,
                       intro_label = "Overview", self_notes = TRUE,
                       footer_author = "Gabriela Romero Campos",
                       code_folding = c("none", "show", "hide"),
                       ggplot_defaults = TRUE, dev = "ragg_png", download_dpi = 300,
                       highlight = "tango", ...) {
  .grc_format("GRC_greenOlive", palette = palette,
              header_img = header_img, footer_img = footer_img, logos = logos,
              logo_chip = logo_chip, intro_label = intro_label, self_notes = self_notes,
              footer_author = footer_author, code_folding = match.arg(code_folding),
              ggplot_defaults = ggplot_defaults, dev = dev, download_dpi = download_dpi,
              highlight = highlight, ...)
}
