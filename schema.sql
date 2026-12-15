CREATE DATABASE IF NOT EXISTS arena212_db;

CREATE TABLE IF NOT EXISTS jeux(
    identifiant INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(100) NOT NULL UNIQUE,
    genre VARCHAR(50) NOT NULL,
    plateforme VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS joueurs(
    identifiant INT PRIMARY KEY AUTO_INCREMENT,
    pseudo VARCHAR(50) UNIQUE NOT NULL,
    nomComplet VARCHAR(50) NOT NULL
    email
    ville
    dateNaissance
    dateInscription
)