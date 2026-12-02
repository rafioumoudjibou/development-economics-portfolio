# Rafiou Moudjibou | Études en économie du développement

Je suis en Magistère de développement économique et en Master 1 Économie du développement, parcours Analyse de projets, au CERDI (Université Clermont Auvergne). Ce portfolio réunit sept travaux collectifs de première année et une étude personnelle en économétrie. J’y présente les questions que nous avons posées, les données que nous avons travaillées et ce que les résultats permettent d’en tirer.

Les [bases et le dictionnaire des variables](Donnees_et_variables.md) donnent les définitions et les unités. Les deux classeurs EViews contiennent également des commentaires sur les en-têtes et un onglet **Dictionnaire**. Le [guide des scripts](code/README.md) indique les fichiers nécessaires pour exécuter les analyses en R.

## Pauvreté monétaire au Nigeria

**Question.** Comment la pauvreté monétaire évolue-t-elle entre 2010 et 2019, et quels écarts observe-t-on selon la zone et le milieu de résidence ?

**Données et méthode.** Nous avons harmonisé quatre vagues de l’enquête GHS-Panel du Nigeria sous R. Nous avons déflaté la consommation annuelle des ménages, l’avons rapportée à leur taille, puis calculé les indices FGT et Watts en tenant compte des poids et des strates de l’enquête. Le seuil retenu dans le rapport est de 82 904 nairas par personne et par an, aux prix de 2010/2011.

**Résultats.** Au seuil retenu, le taux estimé dépasse 96 % sur les trois premières vagues. Les écarts de pauvreté au détriment du Nord et des zones rurales résistent aux comparaisons entre distributions. Le taux proche de 75 % en quatrième vague appelle une lecture prudente, car le renouvellement partiel de l’échantillon limite la comparabilité.

[Rapport](Pauvrete_monetaire_Nigeria_2010_2019.pdf) · [Script R du projet](code/Pauvrete_Nigeria_Script_Original.R) · [Script R simplifié](code/pauvrete-nigeria.R)

## Croissance économique et pays voisins

**Question.** Les pays dont les voisins terrestres croissent rapidement enregistrent-ils eux aussi une croissance plus forte entre 1995 et 2024 ?

**Données et méthode.** Nous avons rapproché les indicateurs macroéconomiques de la Banque mondiale et les frontières terrestres de GeoDist (CEPII). Pour chaque pays, nous avons construit un taux de croissance annuel moyen du PIB réel par habitant et calculé la moyenne simple des taux de ses voisins. Les régressions sont estimées sous EViews en coupe transversale sur 131 pays.

**Résultats.** Dans la spécification finale, un point de croissance supplémentaire chez les voisins est associé à environ **0,20 point** de croissance nationale. Le coefficient dépend des contrôles et du traitement des observations atypiques. Cette analyse mesure une association entre pays.

[Rapport](Croissance_economique_et_pays_voisins_1995_2024.pdf) · [Base EViews annotée](Base_EViews_Croissance_pays_voisins_1995_2024.xlsx)

## Fragmentation ethnolinguistique et croissance économique

**Question.** La fragmentation ethnolinguistique est-elle associée à la croissance, et cette relation varie-t-elle avec l’efficacité gouvernementale ou en Afrique subsaharienne ?

**Données et méthode.** Pour cette étude personnelle, j’ai assemblé une base de 120 pays à partir des WDI et WGI de la Banque mondiale et de l’indice d’Alesina et al. diffusé par QoG. Sous EViews, j’ai comparé des modèles MCO avec interactions et une estimation exploratoire par variables instrumentales sur 116 pays.

**Résultats.** Dans les modèles MCO avec contrôles, ni la fragmentation ni ses interactions ne présentent une association statistiquement robuste avec la croissance. L’efficacité gouvernementale est positivement associée à la croissance en MCO, mais son coefficient devient non significatif après instrumentation. La validité de l’instrument reste une hypothèse importante pour l’interprétation.

[Rapport personnel](Fragmentation_ethnolinguistique_et_croissance_2000_2023.pdf) · [Base EViews annotée](Base_EViews_Fragmentation_2000_2023.xlsx)

## Économie de la famille et pauvreté au Nigeria

**Question.** Dans quelle mesure la taille, la composition et la situation familiale d’un ménage changent-elles la manière dont on mesure et comprend sa pauvreté ?

**Données et méthode.** Nous avons utilisé les modules de consommation, de composition du ménage et d’éducation des quatre vagues du GHS-Panel. Sous R, nous avons comparé la consommation par tête, l’échelle OCDE modifiée et l’échelle de la racine carrée de la taille du ménage.

**Résultats.** Sur les trois premières vagues, passer de la mesure par tête à la racine carrée réduit le taux estimé d’environ 4 à 7 points selon la vague, sans changer le diagnostic de pauvreté élevée au seuil de l’étude. Les moyennes par sexe du chef de ménage masquent des situations contrastées, notamment pour les femmes divorcées ou dont le conjoint est absent.

[Rapport](Economie_familiale_et_pauvrete_Nigeria_2010_2019.pdf)

## Transition démographique du Kenya

**Question.** Comment la fécondité et la mortalité ont-elles évolué au Kenya, et comment ces évolutions influencent-elles la population à long terme ?

**Données et méthode.** Nous avons confronté les enquêtes démographiques et de santé du Kenya aux estimations et projections des Nations unies. Nous avons suivi la fécondité par âge, la descendance finale, la mortalité des enfants et des adultes, ainsi que l’espérance de vie.

**Résultats.** La baisse de la fécondité marque une pause entre 1995 et 2003. La mortalité adulte augmente durant l’épidémie de VIH/sida avant de reculer après 2005. Les projections à l’horizon 2100 varient fortement selon les hypothèses, notamment celles sur la fécondité.

[Rapport](Dynamique_demographique_Kenya_1950_2100.pdf)

## Conjoncture française et simulation d’un choc d’investissement public

**Question.** Dans le contexte français de 2024, quel serait l’effet à court terme d’une hausse de l’investissement public sur l’activité, les importations et les finances publiques ?

**Données et méthode.** Nous avons combiné une lecture des données et notes de l’Insee et de l’OFCE avec une matrice de comptabilité sociale. Cette matrice a servi à calibrer un modèle keynésien en économie ouverte.

**Résultats.** Dans le scénario étudié, une hausse de **26 milliards d’euros** de dépenses publiques produit environ **30,7 milliards** de PIB supplémentaire et **11,7 milliards** d’importations supplémentaires. Le multiplicateur simulé est de **1,18**. Ces ordres de grandeur dépendent des hypothèses d’un modèle statique à prix rigides.

[Rapport](Simulation_macroeconomique_France_2024.pdf)

## Inégalités sociales au Sénégal et en Côte d’Ivoire

**Question.** Comment l’emploi, l’éducation et l’accès aux services publics contribuent-ils à reproduire les inégalités dans les deux pays ?

**Données et méthode.** Nous avons rapproché des indicateurs de la Banque mondiale et de l’UNESCO et des travaux de sociologie. La comparaison porte notamment sur la pauvreté, l’informalité, la scolarisation, le genre et les écarts territoriaux.

**Résultats.** Le rapport relève des mécanismes communs liés au marché du travail et à l’école, ainsi que des différences dans la place des solidarités locales et la distribution territoriale des inégalités. Il montre pourquoi une comparaison des seuls revenus laisse échapper une partie de ces écarts.

[Rapport](Inegalites_sociales_Senegal_Cote_Ivoire.pdf)

## Pouvoir et rapports de genre chez les Baruya

**Question.** Comment se forment des hiérarchies durables et des positions de prestige dans la société étudiée par Maurice Godelier ?

**Matériau et méthode.** Nous avons réalisé une fiche de lecture critique de *La production des Grands hommes*, à partir de l’enquête ethnographique de Godelier auprès des Baruya de Nouvelle-Guinée.

**Résultats.** La synthèse montre le rôle que l’auteur attribue aux rites d’initiation, à la transmission des savoirs et aux règles sociales dans la formation des hiérarchies masculines. La discussion examine aussi les limites d’une lecture fondée sur un seul terrain.

[Fiche de lecture](Ethnologie_Godelier_La_production_des_grands_hommes.pdf)

## Ce que ces travaux m’ont appris

Ces projets sont mes premiers travaux d’analyse appliquée au CERDI. Ils m’ont appris à avancer d’une question de recherche vers des données, à défendre un choix de méthode et à revenir sur une première interprétation quand les résultats la nuancent. Avec le recul, je porte davantage d’attention à la provenance des variables, à la comparabilité des échantillons et à la documentation du code. J’approfondis cette démarche pour les métiers d’études, d’analyse de projets et d’évaluation de programmes.

Les contributions collectives sont créditées sur la page de garde de chaque rapport.
