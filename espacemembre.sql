CREATE DATABASE IF NOT EXISTS EspaceMembre;
USE EspaceMembre;

CREATE TABLE Membre (
    Matricule INT PRIMARY KEY AUTO_INCREMENT,
    Nom VARCHAR(50),
    Prenom VARCHAR(50),
    Adresse VARCHAR(100),
    Tel VARCHAR(20)
);

CREATE TABLE Cotisation (
    NumCotis INT PRIMARY KEY AUTO_INCREMENT,
    DateCotis DATE,
    Mois VARCHAR(20),
    Motif VARCHAR(20),
    Montant DECIMAL(10,2),
    Matricule INT,
    FOREIGN KEY (Matricule) REFERENCES Membre(Matricule)
);
