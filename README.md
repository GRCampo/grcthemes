# grcthemes

R Markdown HTML themes with a fixed header, a main menu built from `#`
headings, a side menu built from the `##` headings of the active section, and
a fixed footer. Each theme ships with a matching ggplot2 theme and colour
scales.

| Theme | Look |
|---|---|
| `greenOlive` | dark olive, peach and sand · League Spartan / Libre Baskerville / Lato |
| `darkWinter` | navy, wine and sand · League Spartan / Libre Baskerville / Lato |
| `pinkFlower` | rose, leaf green and lilac |
| `calmSpring` | sage, coral and cream |
| `cottonCandy` | sky blue and candy pink |
| `forestLake` | lake blue, moss and forest green |
| `sunset` | plum, coral and apricot |
| `colorSafe` | graphite, orange and blue; Okabe-Ito colours for colour-blind readers |

All themes use the same layout and fonts.

## Install

```r
# from GitHub
# install.packages("remotes")
remotes::install_github("GRCampo/grcthemes")

# or from a local copy of this folder
install.packages("path/to/grcthemes", repos = NULL, type = "source")
```

Dependencies (installed automatically): rmarkdown, knitr, htmltools, ggplot2,
scales, systemfonts, ragg. Optional: plotly.

## Use

```yaml
---
title: "My report"
output:
  grcthemes::greenOlive:
    code_folding: show
---
```

Or in RStudio: *File > New File > R Markdown > From Template* and pick

- **greenOlive - guide**: every feature, working, with the syntax next to it.
  Start here.
- **greenOlive - blank**: empty report.
- **darkWinter - guide** and **darkWinter - blank**: the same, in dark winter.
- **(theme) - blank** for each of the other themes.

Rendering needs internet once (the page fonts come from Google Fonts and are
embedded in the HTML); the resulting file works offline.

## Features

- **Navigation**: `#` = main menu tab, `##` = side menu page, one page shown at a
  time; links, back/forward and reload keep the position. Small previous / next links
  at the end of each page.
- **Header and footer**: title, subtitle and, if you want, your logos (see below); footer with the
  author and the last render time.
- **Callouts**: `::: note`, `::: self` (removed with `self_notes: false`),
  `::: attention`, custom titles with `{.attention title="..."}`.
- **Code folding**: `code_folding: show | hide`, per chunk
  `class.source = "fold-hide" | "fold-show"`, plus a "show/hide all" button.
- **Galleries**: chunk option `gallery = TRUE`, a `::: gallery` block, or
  `grc_gallery(files)`.
- **Download**: a camera button on every figure downloads a 300 dpi PNG
  (`download_dpi`, chunk option `download = FALSE`).
- **ggplot2**: theme, 8-colour palette checked for colour blindness, discrete and
  continuous (sequential, diverging) scales, applied automatically in the report.
  Functions: `theme_greenOlive()`, `greenOlive_colors()`,
  `scale_colour_greenOlive()`, `scale_fill_greenOlive_c("seq" | "div")`, ...
  Each theme has its own set: `theme_darkWinter()`, `darkWinter_colors()`, ...

All options: `?greenOlive` (the same in every theme).

## Your logos

The header has no logos unless you ask for them. To use your own (they stay on
your computer, not in this repository):

1. Make a folder with your logos named `logo_*` (colour versions, shown on a
   light badge) and, optionally, `logo_white_*` (used with `logo_chip: false`).
   Files are shown in alphabetical order: `logo_1_university.png`,
   `logo_2_lab.png`, ...
2. Show them in a report, in the YAML: `logos: "path/to/folder"` (or a list of files).
3. To avoid repeating the path, set it once in your `.Rprofile`
   (`usethis::edit_r_profile()` opens it):

   ```r
   options(grcthemes.logos = "C:/Users/me/Documents/my-logos")
   ```

   and write just `logos: true` in the reports that should have them. Without that
   option, `logos: true` shows two placeholder logos.

## Repository layout

```
grcthemes/
├── R/
│   ├── themes.R            # theme registry: fonts, plot colours, palettes  <- edit for a new theme
│   ├── format.R            # shared output-format engine
│   ├── ggplot.R            # shared ggplot helpers
│   ├── gallery.R           # grc_gallery() and the gallery chunk option
│   ├── download.R          # 300 dpi download button (knitr hooks)
│   ├── greenOlive.R        # the greenOlive format + its ggplot functions
│   ├── darkWinter.R, ...   # the same, one file per theme
│   └── zzz.R               # registers the plot fonts when the package loads
└── inst/
    ├── themes/
    │   ├── shared/         # used by every theme
    │   │   ├── template.html   # page skeleton (pandoc template)
    │   │   ├── grc.css         # layout and components (uses only --grc-* variables)
    │   │   ├── grc.js          # menus, folding, galleries, download, footnotes
    │   │   ├── callouts.lua    # ::: note / self / attention
    │   │   ├── fonts/          # .ttf files for plots + OFL licences
    │   │   └── logos/          # placeholder logos: logo_* (badge) and logo_white_*
    │   ├── greenOlive/
    │   │   └── theme.css       # colours and fonts (CSS variables only)
    │   └── darkWinter/, ...    # same structure, one folder per theme
    └── rmarkdown/templates/
        ├── greenOlive/             # guide template
        ├── greenOlive_blank/       # blank template
        ├── darkWinter/             # guide template
        ├── darkWinter_blank/       # blank template
        └── pinkFlower_blank/, ...  # blank template of each other theme
```

## Adding a new theme

Example: `blueSea`.

1. **Colours of the page**: copy `inst/themes/greenOlive/` to
   `inst/themes/blueSea/` and change the values in `theme.css`.
   Optional: `img/header.png` / `img/footer.png` (background images) and
   `logos/` (logos only for this theme; otherwise `shared/logos` is used).
2. **Other fonts** (optional; by default the theme uses the shared ones): put the
   `.ttf` files in `inst/themes/blueSea/fonts/` (download from Google Fonts, keep the
   OFL licence file), change the font names in `theme.css`, and in step 3 replace
   `.grc_fonts_url` and `.grc_fonts` with your own, in the same format.
3. **Registry**: in `R/themes.R`, copy the `greenOlive = list(...)` entry,
   rename it `blueSea` and set `plot`, `palette`, `seq` and `div`.
4. **Functions**: copy `R/greenOlive.R` to `R/blueSea.R` and replace
   `greenOlive` with `blueSea` everywhere.
5. **Package files**: add `'blueSea.R'` to `Collate:` in `DESCRIPTION`
   (before `'zzz.R'`), then run `roxygen2::roxygenise()` to update
   `NAMESPACE` and the help pages in `man/` (never edit those by hand).
6. **Templates** (optional): copy `inst/rmarkdown/templates/greenOlive*`
   and change the `output:` line.
7. Reinstall and render the guide with the new theme.

## Licences

Code and placeholder logos: MIT (see `LICENSE.md`). Fonts: SIL Open Font
License 1.1 (files in `inst/themes/shared/fonts/`).
