# Règles de gestion — Coopérative de livraison à moto, Antananarivo

TP Préparation Examen (décembre 2026) — SGBD : MySQL (choisi à la place de SQLite indiqué dans le sujet).

## Tournées

1. Une tournée est un départ d'un dépôt vers une zone de livraison (l'aller), suivi du retour au dépôt.
2. Une tournée est effectuée par un seul livreur, avec une seule moto, du début à la fin : un livreur ne change jamais de moto en cours de tournée.
3. Un livreur peut utiliser une moto différente d'un jour à l'autre.
4. La date et l'heure de fin d'une tournée sont postérieures à celles du début.
5. Une moto, comme un livreur, ne peut pas faire deux tournées qui se chevauchent dans le temps.
6. Une tournée enregistre sa recette (frais de livraison encaissés) et son carburant, tous deux en Ariary.

## Distances et kilomètres

7. La distance en km est connue à l'avance pour chaque couple (dépôt, zone). Une tournée n'est possible que pour un couple qui a une distance.
8. Les kilomètres effectués par une tournée valent 2 × la distance du couple (aller + retour).

## Bénéfices

9. Bénéfice d'une tournée = recette − carburant.
10. Les bénéfices se totalisent par moto, par jour, et par tournée pour trouver les plus rentables d'un jour.

## Pannes

11. Une moto peut avoir plusieurs périodes de panne, chacune avec une date de début et une date de fin.
12. Une moto est disponible à une date donnée si elle n'est dans aucune période de panne ce jour-là.
13. Le taux de pannes d'une moto pour un mois = jours de panne dans ce mois ÷ 25 jours de travail, en pourcentage. Une panne à cheval sur deux mois est découpée entre les deux mois.

## Salaire

14. Un versement minimum est défini pour chaque moto.
15. Le versement du jour d'une moto = total des recettes de cette moto pour la journée. On suppose un seul livreur par moto et par jour, comme le sujet le laisse entendre.
16. Salaire du livreur = 25 % du versement si celui-ci est supérieur ou égal au minimum, sinon 8 %.
17. Les pourcentages et le versement minimum sont modifiables. Chaque valeur garde sa date d'application, et un salaire se calcule avec les valeurs en vigueur le jour de la tournée, donc les anciens salaires ne changent pas.

## Choix retenus

- **Chevauchements (règle 5)** : contrôlés dans l'application, lors de la saisie d'une tournée (partie 3).
- **Doublons de paramètres (règle 17)** : contrainte d'unicité sur `(moto_id, date_application)` pour le versement minimum, et sur `date_application` pour les pourcentages.
- **Jour d'une tournée** : une tournée est rattachée au jour de sa `date_debut`, pour le versement et le salaire.
- **Kilomètres** : 2 × la distance dépôt → zone (aller + retour).
