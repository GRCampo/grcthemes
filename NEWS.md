# grcthemes 0.2.0

* New format `GRC_report`: same layout, fonts and options as `GRC_greenOlive`,
  plus `palette`, which takes any palette of the fishualize package
  (e.g. `palette: Zebrasoma_velifer`). It changes the colours of the page and the
  default ggplot2 colours. The default is still green (`palette: greenOlive`).
* New RStudio template: *GRC report - blank, choose the palette*.
* fishualize is now a dependency.
* `GRC_greenOlive` is unchanged; existing reports keep working.

# grcthemes 0.1.0

* First theme: `GRC_greenOlive` (dark olive, peach and sand; League Spartan,
  Libre Baskerville and Lato).
* Layout with fixed header (title + logos), main menu from `#`,
  side menu from `##`, fixed footer with author and last update time.
* Callout boxes `::: note`, `::: self` (removable with `self_notes: false`)
  and `::: attention`.
* Code folding (`code_folding: show/hide`, `fold-show`/`fold-hide`).
* Image galleries (`gallery = TRUE`, `::: gallery`, `grc_gallery()`).
* Camera button on every figure to download a 300 dpi PNG.
* ggplot2 theme, 8-colour palette (colour-blind checked), discrete and
  continuous (sequential and diverging) scales, applied automatically.
* Placeholder logos in the package; your own logos via the `logos` option
  (files or a folder) or `options(grcthemes.logos = "folder")` in `.Rprofile`.
