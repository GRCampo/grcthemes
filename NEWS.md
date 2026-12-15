# grcthemes 0.5.0

* New `fonts:` option, in every theme, to change the fonts of titles, text and
  accents: `classic` (the default), `agape`, `stoic`, `tao`,
  `sublime`, `temporalis` and `tener`. Any theme works with any set, and
  the plots follow. `grc_fonts()` lists them; the ggplot themes take the same
  names (`theme_sunset(fonts = "temporalis")`).
* **Changed default**: the footer shows the `author:` of the YAML. Without an
  author, it shows only the update time. `footer_author:` still sets another
  name, and `footer_author: ""` hides the name.
* README rewritten, with pictures of the themes and of what each part of the
  page comes from.

# grcthemes 0.4.0

* Six new themes: `pinkFlower`, `calmSpring`, `cottonCandy`, `forestLake`, `sunset`
  and `colorSafe` (Okabe-Ito colours, for colour-blind readers). Each has its own
  ggplot2 theme, 8-colour palette, continuous scales and a blank RStudio template.
* **Changed default**: the header has no logos unless you ask for them in the YAML.
  `logos: true` shows the ones set with `options(grcthemes.logos = ...)`, or the
  placeholders; a folder or a list of files works as before.
* Small previous / next links at the end of each page, with the name of the page
  they lead to. They follow the reading order and continue into the next tab.

# grcthemes 0.3.0

* **Breaking change**: the themes lost the `GRC_` prefix. `GRC_greenOlive` is now
  `greenOlive` and `GRC_darkWinter` is now `darkWinter`; the old names no longer
  work. In existing reports, change the YAML to `output: grcthemes::greenOlive`.
* The RStudio templates were renamed the same way. Colours, fonts and the
  ggplot2 functions are unchanged.

# grcthemes 0.2.0

* New theme: `GRC_darkWinter` (navy, wine and sand; same fonts and layout as
  `GRC_greenOlive`), with its own ggplot2 theme, 8-colour palette (colour-blind
  checked), sequential and diverging scales, and two RStudio templates.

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
