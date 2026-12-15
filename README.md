# grcthemes

**Turn an R Markdown file into a report that is easy to navigate.** Your headings
become menus, and each page shows one topic. Code can be folded, figures can be
downloaded, and notes go in coloured boxes. Your ggplot2 figures get matching
colours and fonts on their own.

![The same report in two themes](man/figures/hero.png)

<sub>The same report in two themes, <code>greenOlive</code> (left) and
<code>darkWinter</code> (right). Switching themes means changing one line.</sub>

**Contents:** [Install](#install) ·
[Quick start](#quick-start) ·
[How a page is built](#how-a-page-is-built) ·
[Callout boxes](#callout-boxes) ·
[Code and figures](#code-and-figures) ·
[Themes](#themes) ·
[Fonts](#fonts) ·
[Colours for your plots](#colours-for-your-plots) ·
[All options](#all-options) ·
[Your logos](#your-logos) ·
[For developers](#for-developers)

## Install

```r
# install.packages("remotes")
remotes::install_github("GRCampo/grcthemes")
```

Restart R (and RStudio, so the templates appear) after installing. The first
render needs an internet connection to download the page fonts. After that, the
HTML file works offline and you can send it to anyone.

## Quick start

**Option 1: start from a template (recommended the first time).** In RStudio,
go to *File > New File > R Markdown > From Template* and pick
**greenOlive - guide**. This template is a working demo and a cheat sheet in
one: every page shows a feature and, right below it, how to write it. Click
*Knit*.

**Option 2: use your own file.** Change the `output:` line in the YAML header:

```yaml
---
title: "My report"
output:
  grcthemes::greenOlive:
    code_folding: hide
---
```

Then knit as usual. To try another theme, change only the name, for example
`grcthemes::sunset`. Every theme also has a **blank** template.

## How a page is built

The report in the picture comes from the plain R Markdown below. Each numbered
part of the page comes from something you write.

![Parts of a report page, numbered](man/figures/anatomy.png)

| # | What you see | What you write |
|---|---|---|
| 1 | Title and subtitle | `title:` and `subtitle:` in the YAML |
| 2 | Logos (optional) | `logos: true` or a folder ([see below](#your-logos)) |
| 3 | **Main menu**: one tab per `#` heading | `# Results`, `# Methods`, ... |
| 4 | Show or hide all code | `code_folding: show` or `hide` |
| 5 | **Side menu**: one page per `##` heading, one page at a time | `## Growth curves` |
| 6 | Callout box | `::: attention` ... `:::` |
| 7 | Show or hide the code of one chunk | automatic with `code_folding` |
| 8 | Download the figure as a 300 dpi PNG (appears on hover) | automatic |
| 9 | Theme colours, fonts and background in the plot | automatic for every ggplot |
| 10 | Previous / next page links | automatic |
| 11 | Footer with your name and the render time | `author:` (or `footer_author:`) |

The source of that page:

````markdown
---
title: "Crop monitoring 2025"
subtitle: "Drone NDVI and grain yield at five sites"
author: "Your name"
output:
  grcthemes::pinkFlower:
    code_folding: hide
    logos: true
---

# Results

All five sites were flown every five days from sowing to harvest.

## Growth curves

NDVI peaked between days 65 and 85. Site E was sown last and peaked last.

::: attention
Sites D and E were flown with a newer sensor firmware from day 60 on.
:::

```{r}
ggplot(ndvi, aes(day, ndvi, colour = site)) + geom_line()
```

## Yield by site

...

# Methods

## Flights

...
````

Good to know:

- Text between a `#` heading and its first `##` becomes a side-menu page
  called **Overview** (rename it with `intro_label:`).
- A `#` with no `##` below it is a single page, and the side menu is hidden.
- `###` and smaller headings stay inside the current page.
- Links, the browser's back/forward buttons and reloading keep you on the same page.

## Callout boxes

![Note, note to self and attention boxes](man/figures/callouts.png)

```markdown
::: note
Flights were cancelled on rainy days and repeated the next morning.
:::

::: self
Re-run the calibration before adding the 2026 flights.
:::

::: {.attention title="Flight 7 discarded"}
Strong wind at Site B: the images were blurred.
:::
```

- `note` is for general remarks, and `attention` is for things the reader must not miss.
- `self` is for notes to yourself. To send a clean version, set `self_notes: false`
  in the YAML and knit again: every `self` box is removed from the HTML.
- Any box can take its own title: `{.note title="..."}`. Lists, `code` and
  **bold** work inside.

## Code and figures

**Folding code.** With `code_folding: show` or `hide`, each chunk gets a
*Show code* button and the menu bar gets *Show all code*. To make one chunk
start differently from the rest, set `class.source = "fold-hide"` (or
`"fold-show"`) on it.

**Plots.** Every ggplot gets the theme's colours, fonts and background, without
any extra code. Hover a figure and click the camera to download it as a 300 dpi
PNG named after the chunk label.

```r
ggplot(plots, aes(site, yield, fill = site)) + geom_boxplot()  # already themed
```

| Chunk option | Effect |
|---|---|
| `download = FALSE` | no camera button for this chunk (smaller HTML) |
| `gallery = TRUE` | all plots of the chunk become one gallery: a large image with clickable thumbnails |

**Galleries of saved images.** Use `grc_gallery(files, captions)` in a chunk,
or a Markdown block:

```markdown
::: gallery
![Site A](figs/a.png)

![Site B](figs/b.png)
:::
```

## Themes

All themes share the same layout, fonts and features. Only the colours change.

![All eight themes](man/figures/themes.png)

| To use | write in the YAML |
|---|---|
| greenOlive | `grcthemes::greenOlive` |
| darkWinter | `grcthemes::darkWinter` |
| pinkFlower | `grcthemes::pinkFlower` |
| calmSpring | `grcthemes::calmSpring` |
| cottonCandy | `grcthemes::cottonCandy` |
| forestLake | `grcthemes::forestLake` |
| sunset | `grcthemes::sunset` |
| colorSafe | `grcthemes::colorSafe` (Okabe-Ito colours, made for colour-blind readers) |

`grc_themes()` lists them in R.

## Fonts

Each theme comes with League Spartan for titles, Lato for text and Libre
Baskerville italic for accents (subtitle, quotes, captions). To change the
fonts, add `fonts:` with the name of a font set. Any theme works with any set,
and the plots change too.

```yaml
output:
  grcthemes::sunset:
    fonts: "temporalis"
```

![The seven font sets](man/figures/fonts.png)

| Font set | Titles | Text | Accents |
|---|---|---|---|
| `classic` (default) | League Spartan | Lato | Libre Baskerville italic |
| `agape` | Amaranth | Solway | Amaranth italic |
| `stoic` | Glegoo | Meera Inimai | Bitter italic |
| `tao` | Kiwi Maru | Mitr | Fraunces italic |
| `sublime` | Instrument Serif | Familjen Grotesk | Instrument Serif italic |
| `temporalis` | Schibsted Grotesk | Neuton | Neuton italic |
| `tener` | Archivo | Poppins | Poppins italic |

`grc_fonts()` lists them in R. Outside a report, use the same names in the
ggplot themes: `theme_sunset(fonts = "temporalis")`. All fonts are free, from
Google Fonts, under the SIL Open Font License.

## Colours for your plots

Each theme has 8 colours for groups, a **sequential** scale (low to high values)
and a **diverging** scale (values above and below a midpoint).

![Palettes of all eight themes](man/figures/palettes.png)

Inside a report, the group colours are applied automatically. Use the functions
when you want something specific, or to style plots outside a report (scripts,
figures for a paper). Replace `darkWinter` with any theme name:

```r
library(grcthemes)

darkWinter_colors()                # all 8 colours, with names
darkWinter_colors(3)               # the first 3
darkWinter_colors("wine", "sand")  # by name

# groups
ggplot(df, aes(x, y, colour = group)) + geom_point() +
  scale_colour_darkWinter() + theme_darkWinter()

# continuous values
ggplot(grid, aes(x, y, fill = ndvi)) + geom_raster() +
  scale_fill_darkWinter_c("seq")                  # light to dark
ggplot(grid, aes(x, y, fill = change)) + geom_raster() +
  scale_fill_darkWinter_c("div", midpoint = 0)    # two colours around 0
```

- `theme_<name>(grid = "y", legend = "bottom")`: `grid` can be `"xy"`, `"y"`,
  `"x"` or `"none"`.
- `scale_colour_<name>(reverse = TRUE)` reverses the order.
- For more than 8 groups, split the plot with `facet_wrap()`.
- To keep ggplot2's own look in a report, set `ggplot_defaults: false`.

## All options

Everything goes under the theme name in the YAML. Every theme takes the same options.

```yaml
output:
  grcthemes::greenOlive:
    code_folding: hide
    logos: true
    self_notes: false
```

| Option | Default | What it does |
|---|---|---|
| `code_folding` | `none` | `show` or `hide` adds the fold buttons |
| `logos` | none | `true`, a folder, or a list of files ([see below](#your-logos)) |
| `logo_chip` | `true` | `false` puts white logos straight on the header |
| `fonts` | the theme's | a font set: `classic`, `temporalis`, ... ([see above](#fonts)) |
| `intro_label` | `"Overview"` | name of the page made from text before the first `##` |
| `self_notes` | `true` | `false` removes every `::: self` box |
| `footer_author` | the `author:` | name in the footer; `""` shows only the render time |
| `header_img`, `footer_img` | none | background image behind the header or footer |
| `ggplot_defaults` | `true` | `false` stops theming your ggplots |
| `download_dpi` | `300` | resolution of the downloaded PNG; `null` removes the camera buttons |
| `highlight` | `"tango"` | colours of the code |

The full help is in `?greenOlive`.

## Your logos

The header has no logos unless you ask for them.

1. Put your logos in a folder, named `logo_*` (for example `logo_1_university.png`,
   `logo_2_lab.png`). They are shown in alphabetical order, on a light badge.
   With `logo_chip: false`, files named `logo_white_*` are used instead.
2. In the YAML, write `logos: "path/to/folder"`.
3. To avoid typing the path in every report, save it once in your `.Rprofile`
   (`usethis::edit_r_profile()` opens it):

   ```r
   options(grcthemes.logos = "C:/Users/me/Documents/my-logos")
   ```

   Then `logos: true` is enough. Without that option, `logos: true` shows two
   placeholder logos, as in the pictures above.

## For developers

<details>
<summary><b>Repository layout</b></summary>

```
grcthemes/
├── R/
│   ├── themes.R            # theme registry: fonts, plot colours, palettes  <- edit for a new theme
│   ├── fonts.R             # font sets for the fonts: option               <- edit for a new font set
│   ├── format.R            # shared output-format engine
│   ├── ggplot.R            # shared ggplot helpers
│   ├── gallery.R           # grc_gallery() and the gallery chunk option
│   ├── download.R          # 300 dpi download button (knitr hooks)
│   ├── greenOlive.R        # the greenOlive format + its ggplot functions
│   ├── darkWinter.R, ...   # the same, one file per theme
│   └── zzz.R               # registers the plot fonts when the package loads
├── man/figures/            # images used in this README
└── inst/
    ├── themes/
    │   ├── shared/         # used by every theme
    │   │   ├── template.html   # page skeleton (pandoc template)
    │   │   ├── grc.css         # layout and components (uses only --grc-* variables)
    │   │   ├── grc.js          # menus, folding, galleries, download, footnotes, pager
    │   │   ├── callouts.lua    # ::: note / self / attention
    │   │   ├── fonts/          # .ttf files for plots (all themes and font sets) + OFL licences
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

</details>

<details>
<summary><b>Adding a new theme</b></summary>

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

</details>

<details>
<summary><b>Adding a new font set</b></summary>

1. Pick fonts on [Google Fonts](https://fonts.google.com) (OFL licence).
2. Download the `.ttf` files for plots into `inst/themes/shared/fonts/`, with
   the licence as `OFL_<Family>.txt`. Large files (fonts with Asian scripts)
   can be cut down to Latin characters with `pyftsubset` (fontTools), except
   fonts whose licence lists a *Reserved Font Name*: those must stay unmodified.
3. In `R/fonts.R`, copy an entry of `.grc_font_sets` and set the Google Fonts
   URL, the three roles (`title`, `body`, `accent`), the title weights and the files.
4. Reinstall and render a report with `fonts: "<new name>"`.

</details>

## Licences

Code and placeholder logos: MIT (see `LICENSE.md`). Fonts: SIL Open Font
License 1.1 (files and licences in `inst/themes/shared/fonts/`). To keep the
package small, some font files only hold Latin characters (Amaranth,
Archivo, Familjen Grotesk, Fraunces, Glegoo, Instrument Serif, Kiwi Maru,
Meera Inimai, Mitr, Poppins, Schibsted Grotesk, Solway).
