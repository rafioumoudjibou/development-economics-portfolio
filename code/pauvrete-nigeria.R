# Reconstruction de la section 3 et du tableau 1 à partir du rapport.
# Entrée : un CSV harmonisé, une ligne par ménage et par vague.
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) {
  stop("Usage : Rscript analyse.R menages.csv resultats.csv")
}
if (!requireNamespace("survey", quietly = TRUE)) {
  stop("Installez le package survey avec install.packages('survey').")
}

menages <- read.csv(args[1], stringsAsFactors = FALSE)
champs <- c("vague", "menage_id", "zone", "milieu", "totcons",
            "taille_menage", "poids_menage")
if (!all(champs %in% names(menages)) || !nrow(menages)) {
  stop("Le CSV doit contenir : ", paste(champs, collapse = ", "))
}
if (anyNA(menages[champs]) || anyDuplicated(menages[c("vague", "menage_id")])) {
  stop("Vérifiez les valeurs manquantes et l'unicité des ménages par vague.")
}
for (champ in c("totcons", "taille_menage", "poids_menage")) {
  x <- menages[[champ]]
  if (!is.numeric(x) || any(!is.finite(x) | x <= 0)) {
    stop("Valeurs strictement positives attendues dans ", champ, ".")
  }
}

deflateur <- c("1" = 1, "2" = 1.243, "3" = 1.589, "4" = 2.401)
vague <- as.character(menages$vague)
if (any(!vague %in% names(deflateur))) stop("Vagues attendues : 1, 2, 3 ou 4.")

seuil <- 82904
conso <- menages$totcons / (menages$taille_menage * unname(deflateur[vague]))
pauvre <- conso < seuil
ecart <- pmax(0, 1 - conso / seuil)
menages$fgt0 <- as.integer(pauvre)
menages$fgt1 <- ecart
menages$fgt2 <- ecart^2
menages$watts <- pmax(0, log(seuil) - log(conso))
menages$poids_individu <- menages$poids_menage * menages$taille_menage
menages$strate <- interaction(menages$zone, menages$milieu, drop = TRUE)

# Le rapport précise les strates et les poids, sans indiquer d'identifiant
# de grappe pour son calcul des écarts-types. Si disponible, fournissez psu.
grappe <- ~1
if ("psu" %in% names(menages)) {
  if (anyNA(menages$psu) || any(!nzchar(as.character(menages$psu)))) {
    stop("L'identifiant de grappe psu doit être renseigné pour tous les ménages.")
  }
  grappe <- ~psu
} else {
  message("Grappes non fournies : écarts-types stratifiés sans correction par grappe.")
}

estimer <- function(donnees) {
  plan <- survey::svydesign(
    ids = grappe, strata = ~strate, weights = ~poids_individu,
    data = donnees, nest = TRUE
  )
  estimation <- survey::svymean(~fgt0 + fgt1 + fgt2 + watts, plan)
  intervalle <- confint(estimation)
  data.frame(
    vague = donnees$vague[1],
    indicateur = names(coef(estimation)),
    estimation = as.numeric(coef(estimation)),
    ecart_type = as.numeric(survey::SE(estimation)),
    ic95_inf = intervalle[, 1],
    ic95_sup = intervalle[, 2],
    row.names = NULL
  )
}

resultats <- do.call(rbind, lapply(split(menages, vague), estimer))
write.csv(resultats, args[2], row.names = FALSE)
