# ===================================================================
#  Paletas do fishualize (opcao `palette` do formato GRC_report)
#  -----------------------------------------------------------------
#  Recebe o 'spec' de um tema do registro e troca so as cores; fontes e
#  layout continuam os do tema.
#    - graficos: cores originais do peixe (interpoladas como no fishualize)
#    - pagina:   tons derivados das 5 cores do peixe, escurecidos ou
#                clareados ate o texto ter contraste legivel (WCAG AA)
# ===================================================================

.grc_default_palette <- "greenOlive"

.grc_apply_palette <- function(spec, palette = NULL) {
  if (is.null(palette) || identical(palette, .grc_default_palette)) return(spec)
  cols <- .grc_fish_colors(palette)
  page <- .grc_page_colors(cols)

  spec$css_vars <- .grc_css_vars(page)
  spec$plot[names(page$plot)] <- page$plot
  spec$palette  <- cols
  # o ggplot usa o primeiro vetor com cores suficientes para o numero de grupos
  spec$discrete <- lapply(1:50, fishualize::fish, option = palette)
  spec$seq      <- fishualize::fish(256, option = palette)
  spec
}

.grc_fish_colors <- function(palette) {
  if (!is.character(palette) || length(palette) != 1 || is.na(palette)) {
    stop("'palette' must be a single name, e.g. palette: Zebrasoma_velifer", call. = FALSE)
  }
  available <- fishualize::fish_palettes()
  if (!palette %in% available) {
    near <- agrep(palette, available, max.distance = 0.15, ignore.case = TRUE, value = TRUE)
    stop("Unknown palette '", palette, "'. ",
         if (length(near)) paste0("Did you mean: ", paste(near, collapse = ", "), "? "),
         "Use '", .grc_default_palette, "' or a name from fishualize::fish_palettes().",
         call. = FALSE)
  }
  fc <- fishualize::fishcolors
  toupper(fc$hex[fc$option == palette])
}

# ---- conversoes de cor ---------------------------------------------

.grc_lab <- function(hex) {
  grDevices::convertColor(t(grDevices::col2rgb(hex)) / 255, from = "sRGB", to = "Lab")
}

.grc_hex <- function(lab) {
  grDevices::rgb(grDevices::convertColor(matrix(lab, ncol = 3), from = "Lab", to = "sRGB"))
}

.grc_chroma <- function(lab) sqrt(lab[, 2]^2 + lab[, 3]^2)

# Razao de contraste WCAG entre duas cores
.grc_contrast <- function(a, b) {
  lum <- function(hex) {
    x <- grDevices::col2rgb(hex)[, 1] / 255
    sum(ifelse(x <= 0.04045, x / 12.92, ((x + 0.055) / 1.055)^2.4) * c(0.2126, 0.7152, 0.0722))
  }
  l <- sort(c(lum(a), lum(b)))
  (l[2] + 0.05) / (l[1] + 0.05)
}

# Mistura 'col' com preto ou branco, o minimo para atingir 'ratio' contra 'against'
.grc_adjust <- function(col, towards, against, ratio) {
  from <- .grc_lab(col)
  to   <- .grc_lab(towards)
  for (w in seq(0, 1, by = 0.02)) {
    out <- .grc_hex(from + w * (to - from))
    if (.grc_contrast(out, against) >= ratio) break
  }
  out
}

# Mesmo matiz, com luminosidade L e croma limitado: fundos, bordas e textos neutros
.grc_tint <- function(col, L, max_chroma) {
  lab <- .grc_lab(col)
  k <- min(1, max_chroma / max(.grc_chroma(lab), 1e-6))
  .grc_hex(c(L, lab[, 2] * k, lab[, 3] * k))
}

.grc_rgba <- function(hex, alpha) {
  sprintf("rgba(%s, %s)", paste(grDevices::col2rgb(hex), collapse = ", "), alpha)
}

# ---- papeis das cores na pagina --------------------------------------

.grc_page_colors <- function(cols) {
  lab  <- .grc_lab(cols)
  dist <- function(i) sqrt((lab[, 2] - lab[i, 2])^2 + (lab[, 3] - lab[i, 3])^2)

  # principal: a cor mais viva que precise escurecer pouco para receber texto branco
  dark <- vapply(cols, .grc_adjust, "", towards = "black", against = "white", ratio = 6,
                 USE.NAMES = FALSE)
  dark_lab <- .grc_lab(dark)
  # (amarelo/laranja escurecido vira marrom, que nao lembra o peixe: peso maior)
  hue <- (atan2(lab[, 3], lab[, 2]) * 180 / pi) %% 360
  weight <- ifelse(hue > 50 & hue < 115, 1.5, 0.6)
  i1 <- which.max(.grc_chroma(dark_lab) - weight * (lab[, 1] - dark_lab[, 1]))
  # destaque: matiz mais distante da principal; terceira: mais distante das duas
  i2 <- which.max(replace(dist(i1) + 0.3 * .grc_chroma(lab), i1, -Inf))
  i3 <- which.max(replace(pmin(dist(i1), dist(i2)), c(i1, i2), -Inf))

  primary <- dark[i1]
  bg      <- .grc_tint(primary, 99, 1.5)
  side_bg <- .grc_tint(primary, 93, 7)
  on_light <- function(i, ratio) .grc_adjust(cols[i], "black", side_bg, ratio)

  list(
    primary       = primary,
    footer_bg     = .grc_hex(.grc_lab(primary) * 0.65),
    footer_text   = .grc_tint(primary, 95, 5),
    accent        = .grc_adjust(cols[i2], "white", primary, 4.5),
    accent_strong = on_light(i2, 3),
    accent_text   = on_light(i2, 5),
    accent_soft   = .grc_tint(cols[i2], 95, 10),
    third_line    = on_light(i3, 3),
    third_text    = on_light(i3, 5),
    side_bg       = side_bg,
    side_text     = .grc_adjust(primary, "black", side_bg, 7),
    border        = .grc_tint(primary, 85, 8),
    code_bg       = .grc_tint(primary, 96.5, 3.5),
    plot = list(
      bg = bg, text = .grc_tint(primary, 17, 5), muted = .grc_tint(primary, 43, 7),
      grid = .grc_tint(primary, 89, 6), title = primary, strip_bg = side_bg
    )
  )
}

# Sobrepoe todas as variaveis de cor do theme.css
.grc_css_vars <- function(p) {
  c(
    "primary"          = p$primary,
    "primary-text"     = "#FFFFFF",
    "footer-bg"        = p$footer_bg,
    "footer-text"      = p$footer_text,
    "accent"           = p$accent,
    "accent-strong"    = p$accent_strong,
    "accent-soft"      = p$accent_soft,
    "side-bg"          = p$side_bg,
    "side-text"        = p$side_text,
    "border"           = p$border,
    "code-bg"          = p$code_bg,
    "bg"               = p$plot$bg,
    "text"             = p$plot$text,
    "muted"            = p$plot$muted,
    "note-line"        = p$primary,
    "note-bg"          = .grc_rgba(p$side_bg, 0.45),
    "self-line"        = p$third_line,
    "self-title"       = p$third_text,
    "self-bg"          = .grc_rgba(p$third_line, 0.08),
    "attention-line"   = p$accent_strong,
    "attention-title"  = p$accent_text,
    "attention-bg"     = .grc_rgba(p$accent_strong, 0.12),
    "attention-frame"  = .grc_rgba(p$accent_strong, 0.45)
  )
}

# Dependencia HTML com as cores da paleta; carregada depois do theme.css
.grc_palette_dependency <- function(vars, version) {
  dir <- tempfile("grc-palette-")
  dir.create(dir)
  writeLines(c(":root {", sprintf("  --grc-%s: %s;", names(vars), vars), "}"),
             file.path(dir, "palette.css"))
  htmltools::htmlDependency("grcthemes-palette", version, src = dir, stylesheet = "palette.css")
}
