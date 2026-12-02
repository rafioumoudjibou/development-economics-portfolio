# Rafiou Moudjibou | Portfolio en économie du développement

Étudiant au **CERDI (Université Clermont Auvergne)** en deuxième année du Magistère de développement économique et en Master 1 Économie du développement, parcours Analyse de projets. Je travaille sur la pauvreté, les inégalités et la croissance, avec un intérêt pour la recherche appliquée et l’évaluation de programmes en Afrique de l’Ouest.

## Projets à découvrir

### Pauvreté monétaire au Nigeria

**Comment la pauvreté évolue-t-elle selon les régions et les milieux de résidence entre 2010 et 2019 ?** Le rapport exploite quatre vagues de l’enquête GHS-Panel (LSMS-ISA). Sous R, le groupe a calculé les indices FGT et Watts et estimé leur précision avec le package `survey`, en tenant compte de la stratification et des pondérations dans l’analyse. [Lire le rapport](Pauvrete_monetaire_Nigeria_2010_2019.pdf)

### Croissance économique et pays voisins

**La croissance d’un pays est-elle liée à celle de ses voisins ?** À partir des données WDI et CEPII GeoDist, le groupe a construit un indicateur de croissance des pays voisins et estimé cette relation sur un échantillon de 131 pays, pour la période 1995-2024. Le rapport présente les spécifications économétriques et les tests de robustesse. [Lire le rapport](Croissance_economique_et_pays_voisins_1995_2024.pdf)

### Inégalités sociales au Sénégal et en Côte d’Ivoire

**Comment les inégalités se manifestent-elles dans l’emploi, l’éducation et l’accès aux services publics ?** Le rapport compare les deux pays et met en regard les écarts de genre, la précarité du travail et les disparités territoriales. [Lire le rapport](Inegalites_sociales_Senegal_Cote_Ivoire.pdf)

## Autres rapports

| Projet | Question ou méthode | PDF |
| --- | --- | --- |
| Économie de la famille et pauvreté au Nigeria | Sensibilité de la mesure de la pauvreté au choix de l’échelle d’équivalence et à la composition des ménages, sous R | [Rapport](Economie_familiale_et_pauvrete_Nigeria_2010_2019.pdf) |
| Dynamique démographique du Kenya | Évolution de la fécondité et de la mortalité à partir des Enquêtes démographiques et de santé et des projections des Nations unies | [Rapport](Dynamique_demographique_Kenya_1950_2100.pdf) |
| Simulation macroéconomique de la France | Analyse conjoncturelle et simulation d’un choc d’investissement public avec un modèle keynésien en économie ouverte | [Rapport](Simulation_macroeconomique_France_2024.pdf) |

Ces six rapports sont des travaux collectifs réalisés au CERDI en 2025-2026. La page de garde de chaque PDF indique les coauteurs.

## Méthodes et expérience

- **Analyse de données** : enquêtes auprès des ménages sous R, économétrie appliquée sous Stata et EViews, préparation et harmonisation de bases.
- **Suivi et rédaction** : suivi d’activités, préparation de comptes rendus et de supports de suivi au sein de l’association MOSAÏC.
- **Restitution** : rédaction de rapports et présentation de résultats, tutorat universitaire en mathématiques et statistiques à l’Université Clermont Auvergne.


## Code et reproduction

Le [guide d’exécution](code/README.md) décrit les données d’entrée, les dépendances et les commandes R. Deux analyses sont accompagnées d’un script reconstruit à partir du rapport : [pauvreté monétaire au Nigeria](code/pauvrete-nigeria.R) et [croissance économique et pays voisins](code/croissance-pays-voisins.R).
