-- Exécuté UNE SEULE FOIS, à la toute première création de la base.
-- Crée deux tables d'exemple et quelques lignes pour tester.
SET NAMES utf8mb4;
USE bibliotheque;

CREATE TABLE IF NOT EXISTS auteurs (
  id   INT AUTO_INCREMENT PRIMARY KEY,
  nom  VARCHAR(100) NOT NULL,
  pays VARCHAR(60)
);

CREATE TABLE IF NOT EXISTS livres (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  titre     VARCHAR(200) NOT NULL,
  annee     SMALLINT,
  auteur_id INT,
  FOREIGN KEY (auteur_id) REFERENCES auteurs(id) ON DELETE SET NULL
);

INSERT INTO auteurs (nom, pays) VALUES
  ('Tahar Ben Jelloun', 'Maroc'),
  ('Leïla Slimani', 'Maroc'),
  ('Albert Camus', 'France');

INSERT INTO livres (titre, annee, auteur_id) VALUES
  ('L''Enfant de sable', 1985, 1),
  ('Chanson douce', 2016, 2),
  ('L''Étranger', 1942, 3);
