# ragg e usado pelo knitr pelo nome do device ("ragg_png"); declarado aqui para o R CMD check
#' @importFrom ragg agg_png
NULL

# Ao carregar o pacote: registra as fontes de todos os temas no systemfonts
# (usadas pelo device ragg nos plots), sem precisar instalar nada no sistema.
.onLoad <- function(libname, pkgname) {
  # Arquivos: pasta fonts/ do tema, se existir; senao, shared/fonts/.
  # Depois, as combinacoes de R/fonts.R (arquivos em shared/fonts/).
  sources <- c(
    lapply(names(.grc_themes), function(t) list(dir = t, fonts = .grc_themes[[t]]$fonts)),
    lapply(.grc_font_sets, function(s) list(dir = "shared", fonts = s$files))
  )
  done <- character()
  for (src in sources) {
    for (family in setdiff(names(src$fonts), done)) {
      done <- c(done, family)
      files <- src$fonts[[family]]
      # variante que faltar usa a proxima da lista (ex.: sem bold -> regular)
      f <- function(...) {
        slot <- intersect(c(...), names(files))[1]
        x <- files[[slot]]
        own <- system.file("themes", src$dir, "fonts", x, package = pkgname)
        if (nzchar(own)) own else system.file("themes", "shared", "fonts", x, package = pkgname)
      }
      try(systemfonts::register_font(
        family,
        plain = f("plain", "italic"), bold = f("bold", "plain"),
        italic = f("italic", "plain"), bolditalic = f("bolditalic", "bold", "italic", "plain")
      ), silent = TRUE)
    }
  }

  # Com dois devices por chunk (botao de download), o knitr grava o plot num pdf
  # "nulo" antes de redesenhar no ragg. Esse pdf nao conhece as fontes dos temas e
  # geraria avisos; registramos apelidos (so afeta esse rascunho, nao as figuras).
  try({
    families <- unique(c(unlist(lapply(.grc_themes, function(t) names(t$fonts))),
                         unlist(lapply(.grc_font_sets, function(s) names(s$files)))))
    new <- setdiff(families, names(grDevices::pdfFonts()))
    if (length(new)) {
      alias <- stats::setNames(rep(list(grDevices::pdfFonts()$Helvetica), length(new)), new)
      do.call(grDevices::pdfFonts, alias)
      do.call(grDevices::postscriptFonts, alias)
    }
  }, silent = TRUE)
}
