# Données et variables du portfolio

[Retour au portfolio](README.md)

Les deux classeurs destinés à EViews conservent leurs données dans **Feuil1**. Le second onglet donne le dictionnaire, également accessible depuis les commentaires des cellules d’en-tête. Les taux de croissance n’utilisent pas la même échelle dans les deux exercices : ils sont en proportion dans le classeur sur les pays voisins et en pourcentage dans celui sur la fragmentation.

## Croissance économique et pays voisins

[Classeur annoté](Base_EViews_Croissance_pays_voisins_1995_2024.xlsx) · [Rapport](Croissance_economique_et_pays_voisins_1995_2024.pdf)

Le fichier de départ contient 217 lignes de pays ou territoires. Les variables macroéconomiques proviennent des **World Development Indicators** (WDI) de la Banque mondiale. Les frontières terrestres de **GeoDist** (CEPII) servent à sélectionner les voisins dont les taux de croissance sont ensuite moyennés. Une fois les variables du modèle renseignées, l’échantillon d’estimation compte 131 pays.

| Variable | Unité ou type | Définition et usage |
| --- | --- | --- |
| `Country Name` | Identification | Nom du pays dans le classeur. |
| `Country Code` | Identification | Code pays à trois lettres utilisé pour relier les sources. |
| `GDP1995` | PIB par habitant | PIB réel par habitant en 1995. L’en-tête du fichier source contient un espace final. |
| `ln_GDP95` | Logarithme naturel | Logarithme du PIB réel par habitant en 1995. Contrôle du niveau de revenu initial. |
| `TCAM95-24` | Taux en décimal | Croissance annuelle moyenne du PIB réel par habitant sur 29 ans. Par exemple, 0,02 correspond à 2 %. |
| `Invest` | % du PIB | Moyenne de la formation brute de capital sur la période, utilisée comme mesure de l’investissement. |
| `croissance_pop` | % par an | Croissance démographique utilisée comme variable de contrôle. |
| `niveau_primaire` | % | Indicateur de scolarisation primaire disponible dans le classeur. |
| `niveau_secondaire` | % | Taux de scolarisation secondaire utilisé comme approximation du capital humain dans la régression. |
| `niveau_tertiaire` | % | Indicateur de scolarisation dans le supérieur disponible dans le classeur. |
| `trade` | % du PIB | Ouverture commerciale, mesurée par la somme des importations et exportations rapportée au PIB. |
| `neigh_growth` | Taux en décimal | Moyenne simple de la croissance annuelle moyenne des voisins terrestres, identifiés via GeoDist. |
| `gouver` | Indice | Indicateur de gouvernance utilisé comme contrôle institutionnel dans le rapport. |
| `Invest_95` | Variable auxiliaire | Colonne d’investissement de 1995. La spécification principale du rapport utilise Invest, la moyenne de période. |

## Fragmentation ethnolinguistique et croissance économique

[Classeur annoté](Base_EViews_Fragmentation_2000_2023.xlsx) · [Rapport](Fragmentation_ethnolinguistique_et_croissance_2000_2023.pdf)

Les **WDI** fournissent les variables macroéconomiques et les **Worldwide Governance Indicators** (WGI) l’efficacité gouvernementale. L’indice de fragmentation d’Alesina et al. est repris de la base **Quality of Government** (QoG). Chaque ligne représente un pays. La base principale contient 120 pays et l’instrument historique est disponible pour 116 d’entre eux.

| Variable | Unité ou type | Définition et usage |
| --- | --- | --- |
| `COUNTRY` | Identification | Nom du pays dans le classeur. |
| `ISO3` | Identification | Code pays à trois lettres. |
| `SSA` | 0 ou 1 | Indicatrice égale à 1 pour un pays d’Afrique subsaharienne. |
| `PIBPC_2000` | PIB réel par habitant | PIB réel par habitant au début de la période, issu des WDI. |
| `PIBPC_2023` | PIB réel par habitant | PIB réel par habitant à la fin de la période, dans la même unité. |
| `LPIB_INITIAL` | Logarithme naturel | Logarithme du PIB réel par habitant en 2000, utilisé pour tester la convergence conditionnelle. |
| `CROISSANCE` | % par an | Croissance annuelle moyenne du PIB réel par habitant sur 23 ans. La colonne est déjà exprimée en pourcentage. |
| `ELF` | Indice de 0 à 1 | Indice de fragmentation ethnolinguistique d’Alesina et al., issu de QoG. |
| `GOVEFF` | Indice WGI | Moyenne des observations disponibles de l’efficacité gouvernementale entre 2000 et 2023. |
| `ELF_GOVEFF` | Produit des indices | Produit brut de ELF et GOVEFF dans le classeur. Le rapport indique des interactions calculées à partir des variables centrées. |
| `INVEST` | % du PIB | Moyenne de la formation brute de capital fixe sur la période. |
| `POP_GROWTH` | % par an | Moyenne de la croissance annuelle de la population. |
| `EDUCATION` | % | Moyenne du taux brut de scolarisation dans le secondaire. |
| `TRADE` | % du PIB | Moyenne de la somme des exportations et importations de biens et services rapportée au PIB. |
| `GOVEFF_PRE` | Indice WGI | Moyenne de l’efficacité gouvernementale en 1996 et 1998. Instrument exploratoire, disponible pour 116 pays. |

## Enquêtes auprès des ménages au Nigeria

[Rapport sur la pauvreté](Pauvrete_monetaire_Nigeria_2010_2019.pdf) · [Rapport sur la famille](Economie_familiale_et_pauvrete_Nigeria_2010_2019.pdf) · [Guide du code](code/README.md)

Les deux études exploitent le **Nigeria General Household Survey Panel (GHS-Panel)** du National Bureau of Statistics et de la Banque mondiale (LSMS-ISA). Les vagues correspondent à 2010/2011, 2012/2013, 2015/2016 et 2018/2019. Les microdonnées s’obtiennent auprès de leur diffuseur selon ses conditions d’accès.

| Variable ou groupe | Rôle dans les analyses |
| --- | --- |
| Identifiant et taille du ménage | Rapprocher les modules et ramener la consommation à une mesure comparable entre ménages. |
| Consommation annuelle totale (`totcons`) | Mesurer le niveau de vie après déflation et ajustement pour la taille et la composition du ménage. |
| Poids d’enquête (`hhweight`, `wt_wave4`) | Calculer les estimations pondérées. Pour l’étude de la pauvreté monétaire, le poids individuel est obtenu en multipliant le poids ménage par sa taille. |
| Zone géopolitique et milieu de résidence | Construire les profils géographiques et les strates de l’analyse. |
| Âge, sexe, instruction, statut matrimonial et lien au chef de ménage | Décrire la composition des ménages et les configurations familiales dans le second rapport. |
| Indices FGT et Watts | Comparer l’incidence, la profondeur et la sévérité de la pauvreté à partir de la consommation et du seuil de référence. |

La quatrième vague inclut un renouvellement partiel de l’échantillon. Les écarts avec les vagues antérieures doivent être interprétés en tenant compte de ce changement.

## Autres sources du portfolio

| Travail | Sources | Indicateurs ou matériau |
| --- | --- | --- |
| Démographie du Kenya | Enquêtes démographiques et de santé du Kenya, estimations et projections des Nations unies | Fécondité par âge, indice conjoncturel de fécondité, mortalité, espérance de vie et population projetée selon les scénarios. |
| Conjoncture française | Insee, OFCE et matrice de comptabilité sociale utilisée dans le rapport | PIB, consommation, investissement, importations, dépenses et solde publics. La matrice fournit les paramètres de calibration du scénario. |
| Sociologie au Sénégal et en Côte d’Ivoire | Indicateurs de la Banque mondiale et de l’UNESCO, littérature sociologique et sources référencées dans le rapport | Pauvreté, inégalités de revenus, activité informelle, scolarisation et accès aux services. |
| Ethnologie des Baruya | Ouvrage de Maurice Godelier, `La production des Grands hommes` | Matériau ethnographique et concepts liés au pouvoir, aux rites et aux rapports de genre. |
