# TODO — TP Préparation Examen (Décembre 2026)

**Coopérative de livraison à moto, Antananarivo** — PHP Flight MVC, MySQL ou PostgreSQL

## Consignes de remplissage

- Ce fichier est à placer à la racine du dépôt Git du groupe, sous le nom `TODO.md`.
- Cocher chaque case terminée : `[ ]` devient `[x]`.
- Renseigner la colonne **Statut** : `À faire`, `En cours`, `Fait` ou `Bloqué`.
- Renseigner la colonne **Qui** avec le prénom de la personne responsable.
- Faire un commit à chaque étape cochée, puis pousser sur le dépôt (`git push`) afin de rendre l'avancement visible.
- Indiquer en dernière colonne le point bloquant éventuel ou une remarque courte.

## Identification du groupe

| Champ | Valeur |
|---|---|
| Étudiant 1 : MAMISOA Christian Franck | |
| Étudiant 1 : ETU004763 | |
| Étudiant 1 : Christian4763 | |
| Étudiant 2 : RAJO Vonimbola Claudin | |
| Étudiant 2 : ETU004875 | |
| Étudiant 2 : rajovonimbola-rgb | |
| SGBD choisi (MySQL ou PostgreSQL) | MySQL |
| Lien du dépôt Git | https://github.com/Christian4763/Coop-rative-de-livraison-moto-Antananarivo.git |
| Date de dernière mise à jour |  |

## Avancement global
 
| Partie | Progression (cases cochées / total) |
|---|---|
| 0. Préparation | 6 / 6 |
| 1. Conception de la base | 0 / 8 |
| 2. Jeu de données de test | 0 / 6 |
| 3. Saisie des tournées | 0 / 5 |
| 4. Requêtes : bénéfices et rentabilité | 0 / 7 |
| 5. Pannes et disponibilité | 0 / 5 |
| 6. Salaire des livreurs | 0 / 7 |
| 7. Application web (Flight MVC) | 0 / 7 |
| 8. Finalisation | 0 / 5 |
 
---
 
## 0. Préparation
 
| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Dépôt Git créé et partagé avec l'enseignant | Christian | Fait | |
| [x] | Projet Flight MVC installé (`composer install`) et page d'accueil affichée | Christian | Fait | |
| [x] | Structure MVC en place (`controllers`, `models`, `views`, `config`) | Christian | Fait | Dossiers regroupés dans `app/` |
| [x] | Connexion à la base configurée et testée | Christian | Fait | |
| [x] | Répartition des tâches entre les deux membres du binôme | Ensemble | Fait | Répartition par fonctionnalité (de bout en bout) |
| [x] | Lecture complète du sujet et liste des questions au besoin | Ensemble | Fait | |
 
## 1. Conception de la base de données
 
| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Règles de gestion listées (livreur change de moto d'un jour à l'autre, jamais en cours de tournée) | Ensemble | Fait | À figer avant de se séparer |
| [ ] | Modèle conceptuel de données (MCD) dessiné | Rajo | À faire | Relecture : Christian |
| [ ] | Modèle logique de données (MLD) rédigé | Rajo | À faire | Relecture : Christian |
| [ ] | Tables de référence : motos, livreurs, dépôts, zones de livraison | Christian | À faire | |
| [ ] | Distance en km définie par couple (dépôt de départ, zone de livraison) | Christian | À faire | |
| [ ] | Table des tournées : début, fin, recette, carburant, moto, livreur, dépôt, zone | Christian | À faire | |
| [ ] | Table des pannes de moto (date de début, date de fin) | Rajo | À faire | |
| [ ] | Paramètres du salaire : versement minimum par moto, pourcentages 25 % et 8 % (historisés) | Rajo | À faire | |
 
Livrables de cette partie : schéma (image ou PDF) et script `create_tables.sql` dans le dépôt.
 
## 2. Jeu de données de test
 
| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Script `insert_data.sql` créé | Christian | À faire | Rajo ajoute ensuite sa section |
| [ ] | Au moins 4 motos et 4 livreurs | Christian | À faire | |
| [ ] | Au moins 2 dépôts et 4 zones (ex : Analakely, Ivandry) avec distances | Christian | À faire | |
| [ ] | Tournées réparties sur au moins 2 mois, avec plusieurs tournées par jour | Christian | À faire | |
| [ ] | Cas particuliers présents : un livreur sur deux motos à deux jours différents | Christian | À faire | |
| [ ] | Pannes insérées, dont une qui chevauche deux mois | Rajo | À faire | Inclure aussi les paramètres de salaire |
 
## 3. Saisie des tournées
 
| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Formulaire de saisie : date et heure de début | Christian | À faire | |
| [ ] | Formulaire de saisie : date et heure de fin | Christian | À faire | |
| [ ] | Formulaire de saisie : montant de la recette (frais de livraison encaissés) | Christian | À faire | |
| [ ] | Formulaire de saisie : montant du carburant | Christian | À faire | |
| [ ] | Contrôle : un livreur ne change pas de moto en cours de tournée, et la fin est postérieure au début | Christian | À faire | |
 
## 4. Requêtes : bénéfices et rentabilité
 
| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | 1. Liste par jour des motos et du livreur correspondant | Christian | À faire | |
| [ ] | 1.a Colonne « kilomètres effectués » | Christian | À faire | |
| [ ] | 1.b Colonne « montant recette » | Christian | À faire | |
| [ ] | 1.c Colonne « montant carburant » | Christian | À faire | |
| [ ] | 2. Total du montant bénéfice par moto, avec bénéfice = recette − carburant | Christian | À faire | |
| [ ] | 3. Total du montant bénéfice par jour | Christian | À faire | |
| [ ] | 4. Tournées les plus rentables par jour | Christian | À faire | |
 
Livrable : fichier `requetes.sql` contenant les requêtes numérotées comme dans le sujet.
 
## 5. Pannes et disponibilité
 
| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Saisie d'une période de panne pour une moto | Rajo | À faire | |
| [ ] | 1. Motos disponibles à une date donnée (non en panne à cette date) | Rajo | À faire | |
| [ ] | 2. Taux de pannes par mois et par moto, en pourcentage (base : 25 jours de travail par mois) | Rajo | À faire | |
| [ ] | Cas testé : panne à cheval sur deux mois | Rajo | À faire | |
| [ ] | Résultats vérifiés à la main sur un exemple | Rajo | À faire | |
 
## 6. Salaire des livreurs
 
| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Saisie du versement minimum par moto | Rajo | À faire | |
| [ ] | Versement du jour = total des recettes de la moto pour la journée | Rajo | À faire | |
| [ ] | Règle : 25 % du versement si versement ≥ minimum | Rajo | À faire | |
| [ ] | Règle : 8 % du versement si versement < minimum | Rajo | À faire | |
| [ ] | Pourcentages (25 % et 8 %) modifiables depuis l'application | Rajo | À faire | |
| [ ] | Affichage du salaire journalier de chaque livreur | Rajo | À faire | |
| [ ] | Vérification : après modification des pourcentages, les anciens salaires restent inchangés | Rajo | À faire | |
 
Indice de conception : conserver l'historique des paramètres avec une date d'application, ou enregistrer le pourcentage utilisé au moment du calcul.
 
## 7. Application web (Flight MVC)
 
| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Routes définies et documentées | Christian / Rajo | À faire | Chacun documente ses routes |
| [ ] | Page liste journalière motos / livreurs (requête 1) | Christian | À faire | |
| [ ] | Pages bénéfice par moto et bénéfice par jour (requêtes 2 et 3) | Christian | À faire | |
| [ ] | Page des tournées les plus rentables par jour (requête 4) | Christian | À faire | |
| [ ] | Pages pannes : saisie, motos disponibles, taux de pannes | Rajo | À faire | |
| [ ] | Page salaire journalier et page de paramétrage des pourcentages | Rajo | À faire | |
| [ ] | Navigation entre les pages (menu) | Ensemble | À faire | |
 
## 8. Finalisation
 
| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Application testée de bout en bout avec le jeu de données | Ensemble | À faire | |
| [ ] | Dépôt propre : `create_tables.sql`, `insert_data.sql`, `requetes.sql`, schéma, `README.md` | Ensemble | À faire | |
| [ ] | `README.md` : installation, identifiants de test, répartition du travail | Rajo | À faire | Relecture : Christian |
| [ ] | Dernier commit poussé avant l'heure limite | Christian | À faire | |
| [ ] | Les deux membres du binôme sont capables d'expliquer toutes les requêtes | Ensemble | À faire | |
 
---
 
## Journal de bord 
 
| Date | Travail réalisé | Difficultés rencontrées | Prochaine étape |
|---|---|---|---|
| 2026-12-14 | Partie 0 terminée : connexion à la base testée, répartition des tâches décidée (par fonctionnalité), lecture du sujet | Chemins des dossiers `app/` à adapter dans `public/index.php` | Partie 1 : règles de gestion, MCD, MLD, `create_tables.sql` |
| | | | |
| | | | |

