# ================================================================
# Analyse de la pauvreté au Nigeria — GHS-Panel LSMS-ISA
# Économie du développement 2 — CERDI, UCA 2025-2026
# Script 01 : Installation, import et exploration des données
# ================================================================

library(haven)
library(tidyverse)
library(survey)
library(srvyr)
library(janitor)
library(labelled)

# ---- Chemins ----

w1 <- "data/raw/Wave1/"
w2 <- "data/raw/Wave2/"
w3 <- "data/raw/Wave3/"
w4 <- "data/raw/Wave4/"

# ---- Import — visites 1 et 2 pour W1, W2, W3 ----

w1v1 <- read_dta(paste0(w1, "cons_agg_wave1_visit1.dta"))
w1v2 <- read_dta(paste0(w1, "cons_agg_wave1_visit2.dta"))

w2v1 <- read_dta(paste0(w2, "cons_agg_wave2_visit1.dta"))
w2v2 <- read_dta(paste0(w2, "cons_agg_wave2_visit2.dta"))

w3v1 <- read_dta(paste0(w3, "cons_agg_wave3_visit1.dta"))
w3v2 <- read_dta(paste0(w3, "cons_agg_wave3_visit2.dta"))

# Wave 4 : fichier unique (pas de distinction par visite)
w4   <- read_dta(paste0(w4, "totcons_final.dta"))

# ---- Dimensions ----

dim(w1v1); dim(w1v2)
dim(w2v1); dim(w2v2)
dim(w3v1); dim(w3v2)
dim(w4)

# ---- Noms de variables ----

names(w1v2)
names(w2v2)
names(w3v2)
names(w4)

# ---- Variables clés ----

grep("wgt|wt_|wta|pw",             names(w1v2), value = TRUE, ignore.case = TRUE)
grep("wgt|wt_|wta|pw",             names(w3v2), value = TRUE, ignore.case = TRUE)
grep("wgt|wt_|wta|pw",             names(w4),   value = TRUE, ignore.case = TRUE)

grep("cons|exp|agg|pcexp|welfare",  names(w1v2), value = TRUE, ignore.case = TRUE)
grep("cons|exp|agg|pcexp|welfare",  names(w3v2), value = TRUE, ignore.case = TRUE)
grep("cons|exp|agg|pcexp|welfare",  names(w4),   value = TRUE, ignore.case = TRUE)

grep("urban|sector|zone|state",    names(w1v2), value = TRUE, ignore.case = TRUE)
grep("urban|sector|zone|state",    names(w3v2), value = TRUE, ignore.case = TRUE)
grep("urban|sector|zone|state",    names(w4),   value = TRUE, ignore.case = TRUE)

grep("equiv|adult|aeq|hhsize",     names(w1v2), value = TRUE, ignore.case = TRUE)
grep("equiv|adult|aeq|hhsize",     names(w3v2), value = TRUE, ignore.case = TRUE)

# ---- Aperçu ----

head(w1v2, 3)
head(w3v2, 3)
head(w4,   3)
# ================================================================
# Analyse de la pauvreté au Nigeria — GHS-Panel LSMS-ISA
# Économie du développement 2 — CERDI, UCA 2025-2026
# Script 02 — Construction du niveau de vie et variables socio-démographiques
# ================================================================

library(haven)
library(tidyverse)
library(labelled)

# ---- Chemins ----

w1p <- "data/raw/Wave1/"
w2p <- "data/raw/Wave2/"
w3p <- "data/raw/Wave3/"
w4p <- "data/raw/Wave4/"

hh_w1 <- "data/raw/Wave1/Post Harvest Wave 1/Household/"
hh_w2 <- "data/raw/Wave2/Post Harvest Wave 2/Household/"

# ---- Import consommation ----

w1v2 <- read_dta(paste0(w1p, "cons_agg_wave1_visit2.dta"))
w2v2 <- read_dta(paste0(w2p, "cons_agg_wave2_visit2.dta"))
w3v2 <- read_dta(paste0(w3p, "cons_agg_wave3_visit2.dta"))
w4   <- read_dta(paste0(w4p, "totcons_final.dta"))

# ---- Import fichiers roster ----

s1_w1 <- read_dta(paste0(hh_w1, "sect1_harvestw1.dta"))
s1_w2 <- read_dta(paste0(hh_w2, "sect1_harvestw2.dta"))
s1_w3 <- read_dta(paste0(w3p,   "sect1_harvestw3.dta"))
s1_w4 <- read_dta(paste0(w4p,   "sect1_harvestw4.dta"))

# ================================================================
# LIGNE DE PAUVRETÉ
# Source NBS : ligne alimentaire 39 759,49 N
# Alimentation = 60% des dépenses → / 0,60
# Ajustement consommation/dépenses → × 1,1
# Déflateur CPI 2010 → × 1,1374
# Résultat : 82 903,64 N/pers/an en prix 2010/2011
# ================================================================

z    <- 82903.64
defl <- c(w1 = 1, w2 = 1.243, w3 = 1.589, w4 = 2.401)

# ================================================================
# CONSTRUCTION DU NIVEAU DE VIE — W1, W2, W3
# ================================================================

construire_wave <- function(df, annee, deflateur) {
  df %>%
    mutate(
      niv_vie       = totcons,
      taille_menage = hhsize,
      poids_menage  = hhweight,
      poids         = hhsize * hhweight,
      pcexp_reel    = (niv_vie / taille_menage) / deflateur,
      niv_vie_ae    = niv_vie / sqrt(taille_menage),
      pcexp_ae_reel = niv_vie_ae / deflateur,
      zone_n        = as.numeric(zone),
      milieu        = as.numeric(rururb),
      annee         = annee,
      wave          = case_when(annee == 2011 ~ 1,
                                annee == 2013 ~ 2,
                                annee == 2016 ~ 3,
                                TRUE ~ 4)
    ) %>%
    select(hhid, ea, wave, annee, niv_vie, taille_menage,
           poids_menage, poids, pcexp_reel, niv_vie_ae,
           pcexp_ae_reel, zone_n, milieu, state)
}

d1 <- construire_wave(w1v2, 2011, defl["w1"])
d2 <- construire_wave(w2v2, 2013, defl["w2"])
d3 <- construire_wave(w3v2, 2016, defl["w3"])

# ================================================================
# CONSTRUCTION DU NIVEAU DE VIE — W4
# ================================================================

d4 <- w4 %>%
  mutate(
    niv_vie       = totcons_pc * hhsize,
    taille_menage = hhsize,
    poids_menage  = wt_wave4,
    poids         = hhsize * wt_wave4,
    pcexp_reel    = totcons_pc / defl["w4"],
    niv_vie_ae    = niv_vie / sqrt(hhsize),
    pcexp_ae_reel = niv_vie_ae / defl["w4"],
    zone_n        = as.numeric(zone),
    milieu        = ifelse(as.numeric(sector) == 1, 1, 0),
    annee         = 2019,
    wave          = 4
  ) %>%
  select(hhid, ea, wave, annee, niv_vie, taille_menage,
         poids_menage, poids, pcexp_reel, niv_vie_ae,
         pcexp_ae_reel, zone_n, milieu)

# ================================================================
# VARIABLE PAUVRE / NON-PAUVRE + COMPOSANTES FGT
# ================================================================

ajouter_pauvrete <- function(df, seuil) {
  df %>% mutate(
    ligne_pauvrete = seuil,
    pauvre         = as.integer(pcexp_reel < seuil),
    gap            = pmax(0, (seuil - pcexp_reel) / seuil),
    fgt0           = pauvre,
    fgt1           = pauvre * gap,
    fgt2           = pauvre * gap^2
  )
}

d1 <- ajouter_pauvrete(d1, z)
d2 <- ajouter_pauvrete(d2, z)
d3 <- ajouter_pauvrete(d3, z)
d4 <- ajouter_pauvrete(d4, z)

# ================================================================
# EXTRACTION DU CHEF DE MÉNAGE
# s1q3 == 1 → chef ; s1q2 → sexe ; s1q4 → âge
# ================================================================

extraire_chef <- function(df) {
  df %>%
    filter(as.numeric(s1q3) == 1) %>%
    transmute(
      hhid      = hhid,
      sexe_chef = as.numeric(s1q2),
      age_chef  = as.numeric(s1q4)
    )
}

chef_w1 <- extraire_chef(s1_w1)
chef_w2 <- extraire_chef(s1_w2)
chef_w3 <- extraire_chef(s1_w3)
chef_w4 <- extraire_chef(s1_w4)

cat("Doublons chef W1 :", sum(duplicated(chef_w1$hhid)), "\n")
cat("Doublons chef W4 :", sum(duplicated(chef_w4$hhid)), "\n")

# ================================================================
# FUSION AVEC LES BASES DE CONSOMMATION
# ================================================================

d1 <- d1 %>% left_join(chef_w1, by = "hhid")
d2 <- d2 %>% left_join(chef_w2, by = "hhid")
d3 <- d3 %>% left_join(chef_w3, by = "hhid")
d4 <- d4 %>% left_join(chef_w4, by = "hhid")

# ================================================================
# VÉRIFICATIONS FINALES
# ================================================================

cat("\nTaux bruts (non pondérés) :\n")
cat("W1 :", round(mean(d1$pauvre, na.rm = TRUE) * 100, 1), "%\n")
cat("W2 :", round(mean(d2$pauvre, na.rm = TRUE) * 100, 1), "%\n")
cat("W3 :", round(mean(d3$pauvre, na.rm = TRUE) * 100, 1), "%\n")
cat("W4 :", round(mean(d4$pauvre, na.rm = TRUE) * 100, 1), "%\n")

cat("\nNA sexe_chef W1 :", sum(is.na(d1$sexe_chef)), "\n")
cat("NA sexe_chef W4 :", sum(is.na(d4$sexe_chef)), "\n")

cat("\nSexe chef W1 :\n"); table(d1$sexe_chef)
cat("Sexe chef W4 :\n");  table(d4$sexe_chef)
cat("\nMilieu W1 :\n");    table(d1$milieu)
cat("Milieu W4 :\n");     table(d4$milieu)

# ================================================================
# SAUVEGARDE
# ================================================================

saveRDS(d1, "data/clean/d1_wave1.rds")
saveRDS(d2, "data/clean/d2_wave2.rds")
saveRDS(d3, "data/clean/d3_wave3.rds")
saveRDS(d4, "data/clean/d4_wave4.rds")
saveRDS(list(z = z, defl = defl), "data/clean/parametres.rds")

cat("\nScript 02 terminé.\n")
# ================================================================
# Analyse de la pauvreté au Nigeria — GHS-Panel LSMS-ISA
# Économie du développement 2 — CERDI, UCA 2025-2026
# Script 03 — Indices FGT avec écarts-types
# ================================================================

library(tidyverse)
library(survey)

# ---- Chargement des données ----

d1 <- readRDS("data/clean/d1_wave1.rds")
d2 <- readRDS("data/clean/d2_wave2.rds")
d3 <- readRDS("data/clean/d3_wave3.rds")
d4 <- readRDS("data/clean/d4_wave4.rds")
z  <- readRDS("data/clean/parametres.rds")$z

# ---- Ajout de l'indice de Watts ----

ajouter_watts <- function(df, seuil) {
  df %>% mutate(
    watts = ifelse(pauvre == 1 & pcexp_reel > 0,
                   log(seuil / pcexp_reel), 0)
  )
}

d1 <- ajouter_watts(d1, z)
d2 <- ajouter_watts(d2, z)
d3 <- ajouter_watts(d3, z)
d4 <- ajouter_watts(d4, z)

# ================================================================
# PLANS DE SONDAGE
# ids = ~1 : pas de cluster explicite
# strata = interaction(zone, milieu) : stratification géographique
# weights = poids individuels (hhsize * hhweight)
# ================================================================

creer_design <- function(df) {
  df_clean <- df %>%
    filter(!is.na(pcexp_reel), !is.na(poids), !is.na(zone_n), !is.na(milieu))
  svydesign(
    ids     = ~1,
    strata  = ~interaction(zone_n, milieu),
    weights = ~poids,
    data    = df_clean
  )
}

des1 <- creer_design(d1)
des2 <- creer_design(d2)
des3 <- creer_design(d3)
des4 <- creer_design(d4)

# ================================================================
# CALCUL DES FGT NATIONAUX AVEC ÉCARTS-TYPES
# ================================================================

fgt_national <- function(des, vague) {
  est <- svymean(~fgt0 + fgt1 + fgt2 + watts, des, na.rm = TRUE)
  data.frame(
    Vague   = vague,
    FGT0    = coef(est)["fgt0"],
    se_FGT0 = SE(est)["fgt0"],
    FGT1    = coef(est)["fgt1"],
    se_FGT1 = SE(est)["fgt1"],
    FGT2    = coef(est)["fgt2"],
    se_FGT2 = SE(est)["fgt2"],
    Watts   = coef(est)["watts"],
    se_Watts = SE(est)["watts"],
    row.names = NULL
  )
}

res <- bind_rows(
  fgt_national(des1, "2010/2011"),
  fgt_national(des2, "2012/2013"),
  fgt_national(des3, "2015/2016"),
  fgt_national(des4, "2018/2019")
)

print(res)

# ================================================================
# TABLEAU FORMATÉ (style camarade + corrections prof)
# formatC() pour séparateur décimal virgule, pas de % dans cellules
# ================================================================

fmt <- function(x) formatC(x * 100, format = "f", digits = 2, decimal.mark = ",")

tab_fgt <- res %>%
  mutate(
    FGT0  = paste0(fmt(FGT0),  " (", fmt(se_FGT0),  ")"),
    FGT1  = paste0(fmt(FGT1),  " (", fmt(se_FGT1),  ")"),
    FGT2  = paste0(fmt(FGT2),  " (", fmt(se_FGT2),  ")"),
    Watts = paste0(fmt(Watts), " (", fmt(se_Watts), ")")
  ) %>%
  select(Vague, FGT0, FGT1, FGT2, Watts)

print(tab_fgt)

# ================================================================
# SAUVEGARDE
# ================================================================

saveRDS(res,     "data/clean/fgt_national.rds")
saveRDS(tab_fgt, "data/clean/tab_fgt_formate.rds")
write.csv(tab_fgt, "outputs/tables/tableau_fgt_national.csv",
          row.names = FALSE)

cat("\nScript 03 terminé.\n")
# ================================================================
# Script 04 — Analyses intergroupes
# ================================================================

library(tidyverse)
library(survey)

d1 <- readRDS("data/clean/d1_wave1.rds")
d2 <- readRDS("data/clean/d2_wave2.rds")
d3 <- readRDS("data/clean/d3_wave3.rds")
d4 <- readRDS("data/clean/d4_wave4.rds")
z  <- readRDS("data/clean/parametres.rds")$z

ajouter_watts <- function(df, seuil) {
  df %>% mutate(
    watts = ifelse(pauvre == 1 & pcexp_reel > 0, log(seuil / pcexp_reel), 0)
  )
}
d1 <- ajouter_watts(d1, z); d2 <- ajouter_watts(d2, z)
d3 <- ajouter_watts(d3, z); d4 <- ajouter_watts(d4, z)

dan <- bind_rows(d1, d2, d3, d4) %>%
  mutate(
    milieu_res = factor(milieu, levels = c(0,1), labels = c("Rural","Urbain")),
    sexe       = factor(sexe_chef, levels = c(1,2), labels = c("Homme","Femme")),
    zone_lab   = factor(zone_n, levels=1:6,
                        labels=c("North Central","North East","North West",
                                 "South East","South South","South West")),
    groupe_zone = ifelse(zone_n %in% 1:3, "Nord", "Sud")
  )

creer_design <- function(df) {
  df_clean <- df %>% filter(!is.na(pcexp_reel), !is.na(poids),
                            !is.na(zone_n), !is.na(milieu))
  svydesign(ids=~1, strata=~interaction(zone_n, milieu),
            weights=~poids, data=df_clean)
}

# ---- FGT par wave (déjà calculé, on repart de dan) ----

fgt_groupe <- function(df, groupe_var) {
  df %>%
    group_by(wave, !!sym(groupe_var)) %>%
    summarise(
      FGT0  = weighted.mean(fgt0,  poids, na.rm=TRUE),
      FGT1  = weighted.mean(fgt1,  poids, na.rm=TRUE),
      FGT2  = weighted.mean(fgt2,  poids, na.rm=TRUE),
      Watts = weighted.mean(watts, poids, na.rm=TRUE),
      .groups = "drop"
    )
}

res_milieu <- fgt_groupe(dan, "milieu_res")
res_sexe   <- fgt_groupe(dan, "sexe")
res_zone   <- fgt_groupe(dan, "zone_lab")
res_nord_sud <- fgt_groupe(dan, "groupe_zone")

print(res_milieu)
print(res_sexe)
print(res_zone)
print(res_nord_sud)

# ---- Sauvegarde ----

saveRDS(list(milieu=res_milieu, sexe=res_sexe,
             zone=res_zone, nord_sud=res_nord_sud),
        "data/clean/fgt_intergroupes.rds")

cat("\nScript 04 terminé.\n")
# ================================================================
# Script 05 — Dominance stochastique et graphiques
# ================================================================

library(tidyverse)
library(survey)

d1 <- readRDS("data/clean/d1_wave1.rds")
d2 <- readRDS("data/clean/d2_wave2.rds")
d3 <- readRDS("data/clean/d3_wave3.rds")
d4 <- readRDS("data/clean/d4_wave4.rds")
z  <- readRDS("data/clean/parametres.rds")$z

dan <- bind_rows(d1, d2, d3, d4) %>%
  mutate(
    milieu_res  = factor(milieu, levels=c(0,1), labels=c("Rural","Urbain")),
    groupe_zone = ifelse(zone_n %in% 1:3, "Nord", "Sud")
  )

# ================================================================
# DOMINANCE STOCHASTIQUE — ENTRE VAGUES
# On se limite aux pauvres (support pertinent)
# ================================================================

dom_vagues <- function() {
  vagues <- list(
    "2010/2011" = dan %>% filter(wave==1, pcexp_reel <= z) %>% pull(pcexp_reel),
    "2012/2013" = dan %>% filter(wave==2, pcexp_reel <= z) %>% pull(pcexp_reel),
    "2015/2016" = dan %>% filter(wave==3, pcexp_reel <= z) %>% pull(pcexp_reel),
    "2018/2019" = dan %>% filter(wave==4, pcexp_reel <= z) %>% pull(pcexp_reel)
  )
  fonct <- lapply(vagues, ecdf)
  val   <- sort(unique(unlist(vagues)))
  list(fonct=fonct, val=val,
       fx=lapply(fonct, function(f) f(val)))
}

dv <- dom_vagues()

# Matrice dominance ordre 1
n  <- length(dv$fx)
d1_mat <- matrix(FALSE, n, n)
for(i in 1:n) for(j in 1:n)
  d1_mat[i,j] <- all(dv$fx[[i]] >= dv$fx[[j]])
rownames(d1_mat) <- colnames(d1_mat) <- names(dv$fonct)
cat("Dominance ordre 1 (vagues) :\n"); print(d1_mat)

# Matrice dominance ordre 2
diff_val  <- c(0, diff(dv$val))
int_list  <- lapply(dv$fx, function(f) cumsum(f * diff_val))
d2_mat    <- matrix(FALSE, n, n)
for(i in 1:n) for(j in 1:n)
  d2_mat[i,j] <- all(int_list[[i]] >= int_list[[j]])
rownames(d2_mat) <- colnames(d2_mat) <- names(dv$fonct)
cat("\nDominance ordre 2 (vagues) :\n"); print(d2_mat)

# ================================================================
# DOMINANCE STOCHASTIQUE — RURAL vs URBAIN
# ================================================================

cons_rur <- dan %>% filter(milieu==0, pcexp_reel<=z) %>% pull(pcexp_reel)
cons_urb <- dan %>% filter(milieu==1, pcexp_reel<=z) %>% pull(pcexp_reel)
f_rur <- ecdf(cons_rur); f_urb <- ecdf(cons_urb)
val2  <- sort(unique(c(cons_rur, cons_urb)))

cat("\nDominance ordre 1 Rural > Urbain :", all(f_rur(val2) >= f_urb(val2)), "\n")
diff2  <- c(0, diff(val2))
moy_rur <- (f_rur(val2)[-1] + f_rur(val2)[-length(val2)]) / 2
moy_urb <- (f_urb(val2)[-1] + f_urb(val2)[-length(val2)]) / 2
int_rur <- c(0, cumsum(moy_rur * diff(val2)))
int_urb <- c(0, cumsum(moy_urb * diff(val2)))
cat("Dominance ordre 2 Rural > Urbain :", all(int_rur >= int_urb), "\n")

# ================================================================
# DOMINANCE STOCHASTIQUE — NORD vs SUD
# ================================================================

cons_nord <- dan %>% filter(groupe_zone=="Nord", pcexp_reel<=z) %>% pull(pcexp_reel)
cons_sud  <- dan %>% filter(groupe_zone=="Sud",  pcexp_reel<=z) %>% pull(pcexp_reel)
f_nord <- ecdf(cons_nord); f_sud <- ecdf(cons_sud)
val3   <- sort(unique(c(cons_nord, cons_sud)))

cat("\nDominance ordre 1 Nord > Sud :", all(f_nord(val3) >= f_sud(val3)), "\n")
diff3  <- c(0, diff(val3))
moy_nord <- (f_nord(val3)[-1] + f_nord(val3)[-length(val3)]) / 2
moy_sud  <- (f_sud(val3)[-1]  + f_sud(val3)[-length(val3)])  / 2
int_nord <- c(0, cumsum(moy_nord * diff(val3)))
int_sud  <- c(0, cumsum(moy_sud  * diff(val3)))
cat("Dominance ordre 2 Nord > Sud  :", all(int_nord >= int_sud), "\n")

# ================================================================
# GRAPHIQUES
# ================================================================

# Figure 1 — Dominance stochastique ordre 1 entre vagues
couleurs <- c("2010/2011"="steelblue","2012/2013"="darkorange",
              "2015/2016"="forestgreen","2018/2019"="firebrick")
val_plot <- dv$val

png("outputs/figures/fig_dom1_vagues.png", width=1800, height=1200, res=200)
plot(val_plot, dv$fx[["2010/2011"]], type="l", lwd=2, col=couleurs[1],
     xlab="Niveau de vie (N/an)", ylab="F(x)", xlim=c(0,z))
lines(val_plot, dv$fx[["2012/2013"]], lwd=2, col=couleurs[2])
lines(val_plot, dv$fx[["2015/2016"]], lwd=2, col=couleurs[3])
lines(val_plot, dv$fx[["2018/2019"]], lwd=2, col=couleurs[4])
legend("bottomright", legend=names(couleurs), col=couleurs, lwd=2, bty="n")
dev.off()

# Figure 2 — Dominance ordre 2 entre vagues
png("outputs/figures/fig_dom2_vagues.png", width=1800, height=1200, res=200)
plot(val_plot, int_list[["2010/2011"]], type="l", lwd=2, col=couleurs[1],
     xlab="Niveau de vie (N/an)", ylab="Aire cumulée", xlim=c(0,z))
lines(val_plot, int_list[["2012/2013"]], lwd=2, col=couleurs[2])
lines(val_plot, int_list[["2015/2016"]], lwd=2, col=couleurs[3])
lines(val_plot, int_list[["2018/2019"]], lwd=2, col=couleurs[4])
legend("topleft", legend=names(couleurs), col=couleurs, lwd=2, bty="n")
dev.off()

# Figure 3 — Dominance ordre 2 Rural vs Urbain
png("outputs/figures/fig_dom2_milieu.png", width=1800, height=1200, res=200)
plot(val2, int_rur, type="l", lwd=2, col="forestgreen",
     xlab="Niveau de vie (N/an)", ylab="Aire cumulée", xlim=c(0,z))
lines(val2, int_urb, lwd=2, col="steelblue")
legend("topleft", legend=c("Rural","Urbain"),
       col=c("forestgreen","steelblue"), lwd=2, bty="n")
dev.off()

# Figure 4 — Dominance ordre 2 Nord vs Sud
png("outputs/figures/fig_dom2_zone.png", width=1800, height=1200, res=200)
plot(val3, int_nord, type="l", lwd=2, col="firebrick",
     xlab="Niveau de vie (N/an)", ylab="Aire cumulée", xlim=c(0,z))
lines(val3, int_sud, lwd=2, col="steelblue")
legend("topleft", legend=c("Nord","Sud"),
       col=c("firebrick","steelblue"), lwd=2, bty="n")
dev.off()

cat("\nScript 05 terminé. Figures dans outputs/figures/\n")
# ================================================================
# Script 06 — Robustesse et sensibilité
# ================================================================

library(tidyverse)
library(survey)

d1 <- readRDS("data/clean/d1_wave1.rds")
d2 <- readRDS("data/clean/d2_wave2.rds")
d3 <- readRDS("data/clean/d3_wave3.rds")
d4 <- readRDS("data/clean/d4_wave4.rds")
z  <- readRDS("data/clean/parametres.rds")$z

# ================================================================
# PARTIE 1 — SENSIBILITÉ AU CHOIX DE LA LIGNE DE PAUVRETÉ
# ================================================================

lignes <- seq(z * 0.5, z * 1.5, by = z * 0.1)

fgt0_par_ligne <- function(df, lignes) {
  sapply(lignes, function(seuil) {
    weighted.mean(df$pcexp_reel < seuil, df$poids, na.rm=TRUE)
  })
}

tab_sens <- data.frame(
  Ligne_z = round(lignes),
  Ratio_z = round(lignes/z, 2),
  FGT0_W1 = round(fgt0_par_ligne(d1, lignes), 3),
  FGT0_W2 = round(fgt0_par_ligne(d2, lignes), 3),
  FGT0_W3 = round(fgt0_par_ligne(d3, lignes), 3),
  FGT0_W4 = round(fgt0_par_ligne(d4, lignes), 3)
)
print(tab_sens)

# ================================================================
# PARTIE 2 — SENSIBILITÉ AUX ÉCHELLES D'ÉQUIVALENCE
# ================================================================

fgt0_echelle <- function(df, seuil, vague) {
  data.frame(
    Vague        = vague,
    per_capita   = weighted.mean(df$pcexp_reel    < seuil, df$poids, na.rm=TRUE),
    adulte_equiv = weighted.mean(df$pcexp_ae_reel < seuil, df$poids, na.rm=TRUE)
  )
}

tab_echelle <- bind_rows(
  fgt0_echelle(d1, z, "2010/2011"),
  fgt0_echelle(d2, z, "2012/2013"),
  fgt0_echelle(d3, z, "2015/2016"),
  fgt0_echelle(d4, z, "2018/2019")
)
print(tab_echelle)

# ================================================================
# GRAPHIQUE — Courbe de sensibilité
# ================================================================

sens_df <- data.frame(
  ratio = lignes/z,
  W1    = fgt0_par_ligne(d1, lignes),
  W2    = fgt0_par_ligne(d2, lignes),
  W3    = fgt0_par_ligne(d3, lignes),
  W4    = fgt0_par_ligne(d4, lignes)
) %>% pivot_longer(-ratio, names_to="Vague", values_to="FGT0") %>%
  mutate(Vague = recode(Vague,
                        W1="2010/2011", W2="2012/2013", W3="2015/2016", W4="2018/2019"))

png("outputs/figures/fig_sensibilite_z.png", width=1800, height=1200, res=200)
ggplot(sens_df, aes(x=ratio, y=FGT0, color=Vague, group=Vague)) +
  geom_line(linewidth=1.2) + geom_point(size=2) +
  geom_vline(xintercept=1, linetype="dashed", color="grey40") +
  scale_x_continuous(labels=function(x) paste0(round(x,1),"z")) +
  scale_y_continuous(limits=c(0,1), labels=scales::percent) +
  labs(x="Ligne de pauvreté (multiple de z)", y="FGT(0)", color="Vague") +
  theme_minimal(base_size=12) +
  theme(legend.position="bottom")
dev.off()

saveRDS(list(tab_sens=tab_sens, tab_echelle=tab_echelle),
        "data/clean/robustesse.rds")

cat("\nScript 06 terminé.\n")