# ===================================================================
#  Registro de temas
#  -----------------------------------------------------------------
#  Cada tema = uma entrada nesta lista + uma pasta inst/themes/<nome>/
#  com theme.css (cores e fontes). Os .ttf dos plots ficam em shared/fonts/.
#  Passo a passo para criar um tema novo: veja o README.
# ===================================================================

# Fontes usadas pelos temas (um tema pode trazer as suas: veja o README)
# HTML: Google Fonts
.grc_fonts_url <- paste0(
  "https://fonts.googleapis.com/css2?",
  "family=League+Spartan:wght@500;600;700",
  "&family=Libre+Baskerville:ital,wght@0,400;0,700;1,400",
  "&family=Lato:ital,wght@0,400;0,700;1,400",
  "&display=swap"
)
# Plots: arquivos em inst/themes/shared/fonts/
.grc_fonts <- list(
  "Lato" = c(plain = "Lato-Regular.ttf", bold = "Lato-Bold.ttf",
             italic = "Lato-Italic.ttf", bolditalic = "Lato-BoldItalic.ttf"),
  "League Spartan" = c(plain = "LeagueSpartan-Regular.ttf", bold = "LeagueSpartan-Bold.ttf"),
  "Libre Baskerville" = c(plain = "LibreBaskerville-Regular.ttf", bold = "LibreBaskerville-Bold.ttf",
                          italic = "LibreBaskerville-Italic.ttf",
                          bolditalic = "LibreBaskerville-BoldItalic.ttf")
)

.grc_themes <- list(

  greenOlive = list(
    fonts_url = .grc_fonts_url, fonts = .grc_fonts,
    # Tema ggplot
    plot = list(
      font_body = "Lato", font_title = "League Spartan", font_accent = "Libre Baskerville",
      bg = "#FFFCF6", text = "#2F2B25", muted = "#6F6A5C", grid = "#E8DFCC",
      title = "#3F4A33", strip_bg = "#EFE6D2"
    ),
    # Paleta categorica: 8 cores, testada para daltonismo (deuteranopia/protanopia)
    palette = c(
      olive = "#5E6E3F", peach = "#E39A70", sand = "#E0CFA6", blue = "#6A8FB0",
      plum  = "#5A3A52", rose  = "#E7B9C6", dark = "#1F2A1A", grey = "#8C8C8C"
    ),
    # Escalas continuas
    seq = c("#F3ECDD", "#E0CFA6", "#A9B77E", "#7C8B55", "#4F5D36", "#2C3523"),          # creme -> oliva
    div = c("#2F4B66", "#6A8FB0", "#B7CADB", "#F3ECDD", "#EDC2A6", "#C9774C", "#7E3F22") # azul - creme - terracota
  ),

  darkWinter = list(
    fonts_url = .grc_fonts_url, fonts = .grc_fonts,
    # Tema ggplot
    plot = list(
      font_body = "Lato", font_title = "League Spartan", font_accent = "Libre Baskerville",
      bg = "#FDFBF8", text = "#1F1E2B", muted = "#5E6472", grid = "#E6DDD5",
      title = "#2C3F59", strip_bg = "#EFE7DF"
    ),
    # Paleta categorica: 8 cores, testada para daltonismo (deuteranopia/protanopia)
    palette = c(
      navy = "#2C3F59", copper = "#AE4E1A", blue  = "#689BA6", ochre = "#CDA609",
      wine = "#74052C", sand   = "#D9C5B4", green = "#3B6F61", night = "#141227"
    ),
    # Escalas continuas
    seq = c("#F3ECE5", "#D9C5B4", "#689BA6", "#547D92", "#2C3F59", "#141227"),          # areia -> noite
    div = c("#2C3F59", "#689BA6", "#C0D3D8", "#F3ECE5", "#DDB3BB", "#8A2540", "#4F0A20") # azul - areia - vinho
  ),

  pinkFlower = list(
    fonts_url = .grc_fonts_url, fonts = .grc_fonts,
    # Tema ggplot
    plot = list(
      font_body = "Lato", font_title = "League Spartan", font_accent = "Libre Baskerville",
      bg = "#FFFCFD", text = "#2B2229", muted = "#6A5F69", grid = "#EAE3EC",
      title = "#9E3A52", strip_bg = "#F1ECF5"
    ),
    # Paleta categorica: 8 cores, testada para daltonismo (deuteranopia/protanopia)
    palette = c(
      rose = "#E75D82", blue = "#3F5E91", green = "#4D8E59", lilac = "#AC95BE",
      brick = "#B6390A", yellow = "#EEB751", wine = "#632B3B", ink = "#151831"
    ),
    # Escalas continuas
    seq = c("#FBEFF2", "#F4C3CC", "#EA6B78", "#B8455C", "#7A2A40", "#421626"),
    div = c("#24406E", "#3F5E91", "#AFC0DA", "#F6F1F2", "#F3BDC3", "#D4566A", "#7A2A40")
  ),

  calmSpring = list(
    fonts_url = .grc_fonts_url, fonts = .grc_fonts,
    # Tema ggplot
    plot = list(
      font_body = "Lato", font_title = "League Spartan", font_accent = "Libre Baskerville",
      bg = "#FFFDF8", text = "#333333", muted = "#666660", grid = "#EEE6D2",
      title = "#4B6B62", strip_bg = "#FBF1DA"
    ),
    # Paleta categorica: 8 cores, testada para daltonismo (deuteranopia/protanopia)
    palette = c(
      sage = "#89A09A", coral = "#FE8944", blue = "#285F8C", pink = "#E4A9C8",
      green = "#BCCC89", brown = "#8C4C48", violet = "#926DB3", charcoal = "#3A3A3A"
    ),
    # Escalas continuas
    seq = c("#FFF6DF", "#DDE0AE", "#BCCC89", "#93ADA4", "#5F8278", "#3A3A3A"),
    div = c("#1E4565", "#5C8DB5", "#BFD3E2", "#FFF6E3", "#FCCBB8", "#E57B5B", "#93412A")
  ),

  cottonCandy = list(
    fonts_url = .grc_fonts_url, fonts = .grc_fonts,
    # Tema ggplot
    plot = list(
      font_body = "Lato", font_title = "League Spartan", font_accent = "Libre Baskerville",
      bg = "#FCFEFF", text = "#22333A", muted = "#56676F", grid = "#DFEBF2",
      title = "#2A6FA3", strip_bg = "#E6F3FB"
    ),
    # Paleta categorica: 8 cores, testada para daltonismo (deuteranopia/protanopia)
    palette = c(
      teal = "#5B9FA8", pink = "#FC647A", violet = "#6F57BC", sky = "#79C7FF",
      yellow = "#D9B94C", wine = "#711D32", mint = "#93E9BE", navy = "#071E41"
    ),
    # Escalas continuas
    seq = c("#F0F8FF", "#C4E6F7", "#89CFF0", "#4FA0CC", "#2A6FA3", "#163F5F"),
    div = c("#1B4F78", "#4F97CF", "#BFE0F5", "#F9F9FB", "#FFC2CD", "#F0607B", "#A8274A")
  ),

  forestLake = list(
    fonts_url = .grc_fonts_url, fonts = .grc_fonts,
    # Tema ggplot
    plot = list(
      font_body = "Lato", font_title = "League Spartan", font_accent = "Libre Baskerville",
      bg = "#FCFCFC", text = "#1E2433", muted = "#5A5F6E", grid = "#DFE8DA",
      title = "#4059A3", strip_bg = "#DFE9DA"
    ),
    # Paleta categorica: 8 cores, testada para daltonismo (deuteranopia/protanopia)
    palette = c(
      blue = "#4059A3", gold = "#DE9C31", forest = "#436331", sky = "#89AEC2",
      clay = "#AD6C50", moss = "#C0D6A0", wine = "#5A2C39", navy = "#003172"
    ),
    # Escalas continuas
    seq = c("#F2F6E9", "#C4CC90", "#8FB0A6", "#5F82B0", "#4059A3", "#003172"),
    div = c("#003172", "#4059A3", "#B3BFDD", "#F3F6EC", "#D5DCA4", "#8F9C45", "#4B5520")
  ),

  sunset = list(
    fonts_url = .grc_fonts_url, fonts = .grc_fonts,
    # Tema ggplot
    plot = list(
      font_body = "Lato", font_title = "League Spartan", font_accent = "Libre Baskerville",
      bg = "#FFFDF9", text = "#2E2330", muted = "#6E6070", grid = "#EFE4D2",
      title = "#57385C", strip_bg = "#FDF2D6"
    ),
    # Paleta categorica: 8 cores, testada para daltonismo (deuteranopia/protanopia)
    palette = c(
      plum = "#57385C", coral = "#EC7263", teal = "#60979E", apricot = "#FEBE7E",
      rose = "#A75265", green = "#294E21", lilac = "#BFA5DA", night = "#221931"
    ),
    # Escalas continuas
    seq = c("#FFEDBC", "#FEBE7E", "#EC7263", "#A75265", "#57385C", "#2B1A30"),
    div = c("#2F5C63", "#60979E", "#BCD6D8", "#FBF3E2", "#F7B9A6", "#C95A5A", "#6B2740")
  ),

  colorSafe = list(
    fonts_url = .grc_fonts_url, fonts = .grc_fonts,
    # Tema ggplot
    plot = list(
      font_body = "Lato", font_title = "League Spartan", font_accent = "Libre Baskerville",
      bg = "#FFFFFF", text = "#242424", muted = "#5E5E5E", grid = "#E5E5E5",
      title = "#333333", strip_bg = "#F0F0F0"
    ),
    # Paleta categorica: Okabe-Ito (Okabe & Ito 2008), feita para daltonismo
    palette = c(
      blue = "#0072B2", orange = "#E69F00", green = "#009E73", vermillion = "#D55E00",
      sky = "#56B4E9", pink = "#CC79A7", yellow = "#F0E442", black = "#000000"
    ),
    # Escalas continuas
    seq = c("#EAF3FA", "#B5D6EC", "#6FB1DA", "#2F87BF", "#0B5C94", "#06304F"),
    div = c("#08406A", "#0072B2", "#9CCBE6", "#F4F4F2", "#F7CE94", "#DE8410", "#7F3D00")
  )

)

#' Temas disponiveis no pacote
#'
#' @return Vetor com os nomes dos temas (use como `output: grcthemes::<nome>`).
#' @examples
#' grc_themes()
#' @export
grc_themes <- function() names(.grc_themes)

.grc_theme <- function(name) {
  spec <- .grc_themes[[name]]
  if (is.null(spec)) stop("Unknown theme '", name, "'. Available: ",
                          paste(names(.grc_themes), collapse = ", "), call. = FALSE)
  spec$name <- name
  spec
}

# Caminho dentro de inst/themes/
.grc_path <- function(...) system.file("themes", ..., package = "grcthemes")
