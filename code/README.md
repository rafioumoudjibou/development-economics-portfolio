# Scripts R du portfolio

Le dépôt contient le script de travail de l’étude de la pauvreté et deux scripts complémentaires reconstruits à partir des rapports. Les commandes se lancent depuis la racine du dépôt.

```r
install.packages(c("survey", "sandwich", "lmtest"))
```

## Script du projet de pauvreté au Nigeria

Le [script de travail](Pauvrete_Nigeria_Script_Original.R) regroupe l’import des vagues, la construction du niveau de vie, les indices nationaux, les comparaisons entre groupes, la dominance stochastique et la sensibilité aux conventions de mesure. Installez les packages `haven`, `tidyverse`, `survey`, `srvyr`, `janitor` et `labelled`. Préparez les fichiers Stata de chaque vague sous `data/raw/Wave1` à `data/raw/Wave4`, en suivant les noms et la structure utilisés dans le script. Créez les dossiers de sortie `data/clean`, `outputs/tables` et `outputs/figures` avant le lancement.

```sh
Rscript code/Pauvrete_Nigeria_Script_Original.R
```

Le script a été vérifié syntaxiquement. La reproduction complète requiert les fichiers GHS-Panel d’origine.

## Pauvreté monétaire au Nigeria sur données harmonisées

[Consulter le script R](pauvrete-nigeria.R) · [Lire le rapport](../Pauvrete_monetaire_Nigeria_2010_2019.pdf)

Préparer un CSV harmonisé, avec une ligne par ménage et par vague et les colonnes `vague` (1 à 4), `menage_id`, `zone`, `milieu`, `totcons` (consommation annuelle du ménage en nairas courants), `taille_menage` et `poids_menage` (`hhweight` pour les vagues 1 à 3, `wt_wave4` pour la vague 4). Ajouter `psu` si les identifiants de grappe sont disponibles. Sans cette colonne, les écarts-types intègrent les strates et les poids uniquement.

```sh
Rscript code/pauvrete-nigeria.R menages.csv resultats_pauvrete.csv
```

Le CSV de sortie contient les indices nationaux FGT et Watts par vague, exprimés en proportions, leurs écarts-types et leurs intervalles de confiance à 95 %. Les profils par groupe et les tests de dominance nécessitent des traitements complémentaires.

## Croissance économique et pays voisins

Les estimations du rapport ont été effectuées sous EViews. Le script R ci-dessous permet de refaire une spécification à partir de deux CSV préparés séparément.

[Consulter le script R](croissance-pays-voisins.R) · [Lire le rapport](../Croissance_economique_et_pays_voisins_1995_2024.pdf)

Préparer un CSV avec une ligne par pays et les colonnes `iso3`, `pib_hab_1995`, `pib_hab_2024` (PIB réel par habitant dans la même unité), `invest`, `croissance_pop`, `niveau_secondaire`, `trade` et `gouver`. Utiliser les définitions du rapport pour les contrôles. Préparer un second CSV de frontières terrestres avec `iso_o` et `iso_d`. Si la colonne GeoDist `contig` est présente, seules les paires pour lesquelles elle vaut 1 sont retenues.

```sh
Rscript code/croissance-pays-voisins.R pays.csv frontieres.csv coefficients.csv
```

Le script calcule la croissance moyenne des voisins dont les données sont disponibles, puis estime le modèle principal avec écarts-types robustes HC0. Les indicatrices GNQ, GUY et VEN sont incluses si ces pays figurent dans l’échantillon d’estimation.

Les données d’entrée doivent être préparées à partir des sources des rapports. La comparaison avec les tableaux publiés nécessite les bases harmonisées et les choix de traitement de l’analyse d’origine.
