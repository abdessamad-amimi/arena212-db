CREATE DATABASE IF NOT EXISTS arena212_db;

USE arena212_db;

CREATE TABLE
    IF NOT EXISTS jeux (
        identifiant INT PRIMARY KEY AUTO_INCREMENT,
        titre VARCHAR(100) NOT NULL UNIQUE,
        genre VARCHAR(50) NOT NULL,
        plateforme VARCHAR(50)
    );

ALTER TABLE jeux MODIFY plateforme ENUM ('PC', 'Console', 'Mobile');

CREATE TABLE
    IF NOT EXISTS joueurs (
        identifiant INT PRIMARY KEY AUTO_INCREMENT,
        pseudo VARCHAR(50) UNIQUE NOT NULL,
        nomComplet VARCHAR(50) NOT NULL,
        email VARCHAR(80) UNIQUE NOT NULL,
        ville VARCHAR(50) NOT NULL,
        dateNaissance DATE,
        dateInscription DATE DEFAULT (CURRENT_DATE)
    );

CREATE TABLE
    IF NOT EXISTS tournois (
        identifiant INT PRIMARY KEY AUTO_INCREMENT,
        nom VARCHAR(50) NOT NULL,
        idJeu INT NOT NULL,
        ville VARCHAR(50) NOT NULL,
        dateTournoi DATE NOT NULL,
        prizePool DECIMAL(10, 2) CHECK (prizePool >= 0) DEFAULT (0),
        statut ENUM ('avenir', 'encours', 'termine') DEFAULT ("avenir"),
        FOREIGN KEY (idJeu) REFERENCES jeux (identifiant) ON DELETE RESTRICT
    );

CREATE TABLE
    IF NOT EXISTS inscriptions (
        joueur_id INT NOT NULL,
        tournoi_id INT NOT NULL,
        dateInscription DATETIME DEFAULT (CURRENT_TIMESTAMP),
        classementFinal INT CHECK (classementFinal > 0),
        PointsGagnes INT CHECK (PointsGagnes >= 0) DEFAULT (0),
        PRIMARY KEY (joueur_id, tournoi_id),
        FOREIGN KEY (joueur_id) REFERENCES joueurs (identifiant) ON DELETE CASCADE,
        FOREIGN KEY (tournoi_id) REFERENCES tournois (identifiant) ON DELETE CASCADE
    );