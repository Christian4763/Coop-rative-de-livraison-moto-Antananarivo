CREATE DATABASE IF NOT EXISTS coop_moto CHARACTER SET utf8mb4;
USE coop_moto;

CREATE TABLE moto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL UNIQUE,
    modele VARCHAR(50)
);

CREATE TABLE livreur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE depot (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE zone (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE distance (
    depot_id INT NOT NULL,
    zone_id INT NOT NULL,
    km DECIMAL(6,2) NOT NULL,
    PRIMARY KEY (depot_id, zone_id),
    FOREIGN KEY (depot_id) REFERENCES depot(id),
    FOREIGN KEY (zone_id) REFERENCES zone(id)
);

CREATE TABLE tournee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME NOT NULL,
    recette DECIMAL(12,2) NOT NULL DEFAULT 0,
    carburant DECIMAL(12,2) NOT NULL DEFAULT 0,
    moto_id INT NOT NULL,
    livreur_id INT NOT NULL,
    depot_id INT NOT NULL,
    zone_id INT NOT NULL,
    CHECK (date_fin > date_debut),
    FOREIGN KEY (moto_id) REFERENCES moto(id),
    FOREIGN KEY (livreur_id) REFERENCES livreur(id),
    FOREIGN KEY (depot_id, zone_id) REFERENCES distance(depot_id, zone_id)
);

CREATE TABLE panne (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moto_id INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    CHECK (date_fin >= date_debut),
    FOREIGN KEY (moto_id) REFERENCES moto(id)
);

CREATE TABLE versement_minimum (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moto_id INT NOT NULL,
    montant DECIMAL(12,2) NOT NULL,
    date_application DATE NOT NULL,
    FOREIGN KEY (moto_id) REFERENCES moto(id)
);

CREATE TABLE parametre_salaire (
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_application DATE NOT NULL,
    pct_normal DECIMAL(5,2) NOT NULL DEFAULT 25,
    pct_reduit DECIMAL(5,2) NOT NULL DEFAULT 8
);