# Reconstruction de l'indicateur de voisinage et du modèle (5) du rapport.
# Entrées : une ligne par pays et une liste de frontières terrestres.
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 3L) {
  stop("Usage : Rscript analyse.R pays.csv frontieres.csv coefficients.csv")
}
if (!requireNamespace("sandwich", quietly = TRUE) ||
    !requireNamespace("lmtest", quietly = TRUE)) {
  stop("Installez les packages sandwich et lmtest.")
}

pays <- read.csv(args[1], stringsAsFactors = FALSE)
frontieres <- read.csv(args[2], stringsAsFactors = FALSE)
controles <- c("invest", "croissance_pop", "niveau_secondaire", "trade", "gouver")
champs <- c("iso3", "pib_hab_1995", "pib_hab_2024", controles)
if (!all(champs %in% names(pays)) || !all(c("iso_o", "iso_d") %in% names(frontieres))) {
  stop("Vérifiez les colonnes d'entrée dans le README.")
}
if (anyNA(pays$iso3) || any(!grepl("^[A-Z]{3}$", pays$iso3)) ||
    anyDuplicated(pays$iso3)) {
  stop("Attendu : un code ISO3 unique par pays.")
}
for (champ in champs[-1]) {
  x <- pays[[champ]]
  if (!is.numeric(x) || any(!is.na(x) & !is.finite(x))) {
    stop("Colonne numérique attendue : ", champ)
  }
}
pib95 <- pays$pib_hab_1995
pib24 <- pays$pib_hab_2024
pib95[!is.na(pib95) & pib95 <= 0] <- NA_real_
pib24[!is.na(pib24) & pib24 <= 0] <- NA_real_
pays$ln_gdp95 <- log(pib95)
pays$tcam <- (pib24 / pib95)^(1 / 29) - 1

liens <- frontieres[c("iso_o", "iso_d")]
if (anyNA(liens) || any(!grepl("^[A-Z]{3}$", liens$iso_o)) ||
    any(!grepl("^[A-Z]{3}$", liens$iso_d))) {
  stop("Codes ISO3 attendus dans les deux colonnes de frontières.")
}
if ("contig" %in% names(frontieres)) {
  liens <- liens[which(frontieres$contig == 1), , drop = FALSE]
}
inverse <- setNames(liens[c("iso_d", "iso_o")], names(liens))
liens <- unique(rbind(liens, inverse))
liens <- liens[liens$iso_o != liens$iso_d, , drop = FALSE]
tcam_voisin <- pays$tcam[match(liens$iso_d, pays$iso3)]
observes <- is.finite(tcam_voisin)
if (!any(observes)) stop("Aucun voisin ne dispose de la croissance nécessaire.")
moyennes <- tapply(tcam_voisin[observes], liens$iso_o[observes], mean)
pays$neigh_growth <- as.numeric(moyennes[match(pays$iso3, names(moyennes))])

variables <- c("tcam", "neigh_growth", "ln_gdp95", controles)
echantillon <- pays[complete.cases(pays[variables]), , drop = FALSE]
dummies <- c("GNQ", "GUY", "VEN")
for (iso in intersect(dummies, echantillon$iso3)) {
  echantillon[[paste0("d_", tolower(iso))]] <- as.integer(echantillon$iso3 == iso)
}
regresseurs <- c(variables[-1], intersect(paste0("d_", tolower(dummies)), names(echantillon)))
if (nrow(echantillon) <= length(regresseurs) + 1L) {
  stop("Nombre insuffisant de pays complets pour l'estimation.")
}
modele <- lm(reformulate(regresseurs, response = "tcam"), data = echantillon)
if (anyNA(coef(modele))) stop("Variables colinéaires : vérifiez les données d'entrée.")

tests <- lmtest::coeftest(modele, vcov. = sandwich::vcovHC(modele, type = "HC0"))
resultats <- data.frame(
  variable = rownames(tests),
  coefficient = tests[, 1], ecart_type_hc0 = tests[, 2],
  statistique_t = tests[, 3], p_value = tests[, 4],
  observations = nobs(modele), row.names = NULL
)
write.csv(resultats, args[3], row.names = FALSE)
