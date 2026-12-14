# Modèle Logique de Données (MLD) — `coop_moto`

Ce document présente le Modèle Logique de Données relationnel issu du script SQL de la base `coop_moto`.

## Conventions de notation
* **<u>attribut</u>** : Clé primaire (PK)
* **#attribut** : Clé étrangère (FK)
* **<u>#attribut</u>** : Clé primaire composée d'une clé étrangère

---

## 1. Schéma relationnel

* **MOTO** (<u>id</u>, immatriculation, modele)
* **LIVREUR** (<u>id</u>, nom)
* **DEPOT** (<u>id</u>, nom)
* **ZONE** (<u>id</u>, nom)
* **DISTANCE** (<u>#depot_id</u>, <u>#zone_id</u>, km)
* **TOURNEE** (<u>id</u>, date_debut, date_fin, recette, carburant, #moto_id, #livreur_id, #depot_id, #zone_id)
* **PANNE** (<u>id</u>, #moto_id, date_debut, date_fin)
* **VERSEMENT_MINIMUM** (<u>id</u>, #moto_id, montant, date_application)
* **PARAMETRE_SALAIRE** (<u>id</u>, date_application, pct_normal, pct_reduit)

---

## 2. Détail des relations et contraintes

### `MOTO`
* **Clé primaire :** `id` (auto-incrémenté)
* **Attributs :**
  * `immatriculation` : `VARCHAR(20)`, obligatoire (`NOT NULL`), unique (`UNIQUE`)
  * `modele` : `VARCHAR(50)`, facultatif

### `LIVREUR`
* **Clé primaire :** `id` (auto-incrémenté)
* **Attributs :**
  * `nom` : `VARCHAR(100)`, obligatoire (`NOT NULL`)

### `DEPOT`
* **Clé primaire :** `id` (auto-incrémenté)
* **Attributs :**
  * `nom` : `VARCHAR(100)`, obligatoire (`NOT NULL`)

### `ZONE`
* **Clé primaire :** `id` (auto-incrémenté)
* **Attributs :**
  * `nom` : `VARCHAR(100)`, obligatoire (`NOT NULL`)

### `DISTANCE`
* **Clé primaire composée :** `(depot_id, zone_id)`
* **Clés étrangères :**
  * `depot_id` référence `DEPOT(id)`
  * `zone_id` référence `ZONE(id)`
* **Attributs :**
  * `km` : `DECIMAL(6,2)`, obligatoire (`NOT NULL`)

### `TOURNEE`
* **Clé primaire :** `id` (auto-incrémenté)
* **Clés étrangères :**
  * `moto_id` référence `MOTO(id)`
  * `livreur_id` référence `LIVREUR(id)`
  * `(depot_id, zone_id)` référence `DISTANCE(depot_id, zone_id)`
* **Attributs & contraintes :**
  * `date_debut` : `DATETIME`, obligatoire (`NOT NULL`)
  * `date_fin` : `DATETIME`, obligatoire (`NOT NULL`), contrainte `date_fin > date_debut`
  * `recette` : `DECIMAL(12,2)`, obligatoire (`NOT NULL`), défaut `0`
  * `carburant` : `DECIMAL(12,2)`, obligatoire (`NOT NULL`), défaut `0`

### `PANNE`
* **Clé primaire :** `id` (auto-incrémenté)
* **Clé étrangère :**
  * `moto_id` référence `MOTO(id)`
* **Attributs & contraintes :**
  * `date_debut` : `DATE`, obligatoire (`NOT NULL`)
  * `date_fin` : `DATE`, obligatoire (`NOT NULL`), contrainte `date_fin >= date_debut`

### `VERSEMENT_MINIMUM`
* **Clé primaire :** `id` (auto-incrémenté)
* **Clé étrangère :**
  * `moto_id` référence `MOTO(id)`
* **Attributs :**
  * `montant` : `DECIMAL(12,2)`, obligatoire (`NOT NULL`)
  * `date_application` : `DATE`, obligatoire (`NOT NULL`)

### `PARAMETRE_SALAIRE`
* **Clé primaire :** `id` (auto-incrémenté)
* **Attributs :**
  * `date_application` : `DATE`, obligatoire (`NOT NULL`)
  * `pct_normal` : `DECIMAL(5,2)`, obligatoire (`NOT NULL`), défaut `25`
  * `pct_reduit` : `DECIMAL(5,2)`, obligatoire (`NOT NULL`), défaut `8`