# ===================================================================
#  Combinacoes de fontes (YAML: fonts: "<nome>")
#  -----------------------------------------------------------------
#  Independentes das cores: qualquer tema aceita qualquer combinacao.
#  Sem `fonts`, cada tema usa as fontes dele (R/themes.R + theme.css).
#
#  Cada combinacao tem tres papeis:
#    title  = titulo do relatorio, ## e ###, abas do menu, titulos dos plots
#    body   = texto, menus, tabelas, eixos dos plots
#    accent = subtitulo, citacoes, legendas de figuras, subtitulo e caption dos plots
#  e, para cada papel, a familia + um generico de reserva (serif / sans-serif).
#  title_weight: peso de titulo e ##; title_weight_sub: ### e abas do menu.
#  accent_italic: FALSE = o destaque fica em pe (a fonte nao tem italico).
#  body_adjust (opcional): font-size-adjust do texto, para fontes de olho
#  pequeno (ex.: Neuton); plot_scale (opcional): multiplica o base_size dos plots.
#
#  HTML: Google Fonts (url). Plots: arquivos .ttf em inst/themes/shared/fonts/,
#  so com os caracteres latinos (subset feito com fontTools; licenca OFL em
#  OFL_<Familia>.txt na mesma pasta).
# ===================================================================

.gf <- function(...) paste0("https://fonts.googleapis.com/css2?",
                            paste0("family=", c(...), collapse = "&"), "&display=swap")

.grc_font_sets <- list(

  # League Spartan + Lato, com Libre Baskerville italico (o padrao dos temas)
  classic = list(
    url = .grc_fonts_url,
    title = c("League Spartan", "sans-serif"), title_weight = 700, title_weight_sub = 600,
    body = c("Lato", "sans-serif"),
    accent = c("Libre Baskerville", "serif"), accent_italic = TRUE,
    files = .grc_fonts
  ),

  # Amaranth (sem serifa, caligrafica) + Solway (serifa grossa e macia)
  agape = list(
    url = .gf("Amaranth:ital,wght@0,400;0,700;1,400;1,700", "Solway:wght@400;700"),
    title = c("Amaranth", "sans-serif"), title_weight = 700, title_weight_sub = 700,
    body = c("Solway", "serif"),
    accent = c("Amaranth", "sans-serif"), accent_italic = TRUE,
    files = list(
      "Amaranth" = c(plain = "Amaranth-Regular.ttf", bold = "Amaranth-Bold.ttf",
                     italic = "Amaranth-Italic.ttf", bolditalic = "Amaranth-BoldItalic.ttf"),
      "Solway" = c(plain = "Solway-Regular.ttf", bold = "Solway-Bold.ttf")
    )
  ),

  # Glegoo (serifa grossa) + Meera Inimai (sem serifa, simples) + Bitter italico
  stoic = list(
    url = .gf("Glegoo:wght@400;700", "Meera+Inimai", "Bitter:ital,wght@1,400"),
    title = c("Glegoo", "serif"), title_weight = 700, title_weight_sub = 700,
    body = c("Meera Inimai", "sans-serif"),
    accent = c("Bitter", "serif"), accent_italic = TRUE,
    files = list(
      "Glegoo" = c(plain = "Glegoo-Regular.ttf", bold = "Glegoo-Bold.ttf"),
      "Meera Inimai" = c(plain = "MeeraInimai-Regular.ttf"),
      "Bitter" = c(italic = "Bitter-Italic.ttf")
    )
  ),

  # Kiwi Maru (serifa arredondada) + Mitr (sem serifa, arredondada) + Fraunces italico
  tao = list(
    url = .gf("Kiwi+Maru:wght@400;500", "Mitr:wght@400;600", "Fraunces:ital,wght@1,400"),
    title = c("Kiwi Maru", "serif"), title_weight = 500, title_weight_sub = 500,
    body = c("Mitr", "sans-serif"),
    accent = c("Fraunces", "serif"), accent_italic = TRUE,
    files = list(
      "Kiwi Maru" = c(plain = "KiwiMaru-Regular.ttf", bold = "KiwiMaru-Medium.ttf"),
      "Mitr" = c(plain = "Mitr-Regular.ttf", bold = "Mitr-SemiBold.ttf"),
      "Fraunces" = c(italic = "Fraunces-Italic.ttf")
    )
  ),

  # Instrument Serif (serifa alta e estreita) + Familjen Grotesk (grotesca)
  sublime = list(
    url = .gf("Instrument+Serif:ital@0;1", "Familjen+Grotesk:ital,wght@0,400;0,700;1,400;1,700"),
    title = c("Instrument Serif", "serif"), title_weight = 400, title_weight_sub = 400,
    body = c("Familjen Grotesk", "sans-serif"),
    accent = c("Instrument Serif", "serif"), accent_italic = TRUE,
    files = list(
      "Instrument Serif" = c(plain = "InstrumentSerif-Regular.ttf",
                             italic = "InstrumentSerif-Italic.ttf"),
      "Familjen Grotesk" = c(plain = "FamiljenGrotesk-Regular.ttf", bold = "FamiljenGrotesk-Bold.ttf",
                             italic = "FamiljenGrotesk-Italic.ttf",
                             bolditalic = "FamiljenGrotesk-BoldItalic.ttf")
    )
  ),

  # Schibsted Grotesk (grotesca de jornal) + Neuton (serifa classica)
  temporalis = list(
    url = .gf("Schibsted+Grotesk:ital,wght@0,400..700;1,400..700", "Neuton:ital,wght@0,400;0,700;1,400"),
    title = c("Schibsted Grotesk", "sans-serif"), title_weight = 700, title_weight_sub = 600,
    body = c("Neuton", "serif"), body_adjust = 0.5, plot_scale = 1.15,   # Neuton tem olho pequeno
    accent = c("Neuton", "serif"), accent_italic = TRUE,
    files = list(
      "Schibsted Grotesk" = c(plain = "SchibstedGrotesk-Regular.ttf", bold = "SchibstedGrotesk-Bold.ttf",
                              italic = "SchibstedGrotesk-Italic.ttf",
                              bolditalic = "SchibstedGrotesk-BoldItalic.ttf"),
      "Neuton" = c(plain = "Neuton-Regular.ttf", bold = "Neuton-Bold.ttf", italic = "Neuton-Italic.ttf")
    )
  ),

  # Archivo (grotesca de lados retos) + Poppins (geometrica)
  tener = list(
    url = .gf("Archivo:ital,wght@0,400..700;1,400", "Poppins:ital,wght@0,400;0,600;0,700;1,400;1,700"),
    title = c("Archivo", "sans-serif"), title_weight = 700, title_weight_sub = 600,
    body = c("Poppins", "sans-serif"),
    accent = c("Poppins", "sans-serif"), accent_italic = TRUE,
    files = list(
      "Archivo" = c(plain = "Archivo-Regular.ttf", bold = "Archivo-Bold.ttf", italic = "Archivo-Italic.ttf"),
      "Poppins" = c(plain = "Poppins-Regular.ttf", bold = "Poppins-Bold.ttf",
                    italic = "Poppins-Italic.ttf", bolditalic = "Poppins-BoldItalic.ttf")
    )
  )
)

#' Font combinations
#'
#' Names accepted by the `fonts` option of every theme (in the YAML:
#' `fonts: "temporalis"`) and by the `fonts` argument of the ggplot themes
#' (`theme_sunset(fonts = "temporalis")`). Any theme works with any combination.
#'
#' @return A data frame with the name and the fonts used for titles, text and
#'   accents (subtitle, quotes, captions).
#' @examples
#' grc_fonts()
#' @export
grc_fonts <- function() {
  data.frame(
    name   = names(.grc_font_sets),
    title  = vapply(.grc_font_sets, function(s) s$title[1], ""),
    body   = vapply(.grc_font_sets, function(s) s$body[1], ""),
    accent = vapply(.grc_font_sets, function(s) paste0(s$accent[1], if (s$accent_italic) " italic" else ""), ""),
    row.names = NULL
  )
}

.grc_fontset <- function(name) {
  fs <- if (is.character(name) && length(name) == 1) .grc_font_sets[[name]]
  if (is.null(fs)) stop("Unknown fonts '", paste(name, collapse = ", "), "'. Available: ",
                        paste(names(.grc_font_sets), collapse = ", "), call. = FALSE)
  fs$name <- name
  fs
}

# Troca as fontes de um tema (spec de .grc_theme) pelas de uma combinacao
.grc_apply_fontset <- function(spec, fs) {
  spec$fonts_url <- fs$url
  spec$plot$font_title  <- fs$title[1]
  spec$plot$font_body   <- fs$body[1]
  spec$plot$font_accent <- fs$accent[1]
  spec$plot$accent_italic <- fs$accent_italic
  spec$plot$scale <- if (is.null(fs$plot_scale)) 1 else fs$plot_scale
  spec$fontset <- fs
  spec
}

# CSS que sobrepoe as variaveis de fonte do theme.css (arquivo temporario,
# entra como htmlDependency depois do theme.css)
.grc_fontset_dep <- function(fs, version) {
  fam <- function(x) paste0('"', x[1], '", ', x[2])
  css <- paste0(
    ":root {\n",
    "  --grc-font-title: ", fam(fs$title), ";\n",
    "  --grc-font-body: ", fam(fs$body), ";\n",
    "  --grc-font-accent: ", fam(fs$accent), ";\n",
    "  --grc-accent-style: ", if (fs$accent_italic) "italic" else "normal", ";\n",
    "  --grc-title-weight: ", fs$title_weight, ";\n",
    "  --grc-title-weight-sub: ", fs$title_weight_sub, ";\n",
    if (!is.null(fs$body_adjust)) paste0("  --grc-body-adjust: ", fs$body_adjust, ";\n"),
    "}\n")
  dir <- file.path(tempdir(), paste0("grcthemes-fonts-", fs$name))
  dir.create(dir, showWarnings = FALSE, recursive = TRUE)
  writeLines(css, file.path(dir, "fonts.css"))
  htmltools::htmlDependency(paste0("grcthemes-fonts-", fs$name), version, src = dir,
                            stylesheet = "fonts.css")
}
