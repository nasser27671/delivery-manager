-- Requêtes d'exemple sur la base "bibliotheque"
-- Dans VS Code (extension Database Client) : placez le curseur sur une requête
-- puis Ctrl+Entrée (Cmd+Entrée sur Mac) pour l'exécuter.

USE bibliotheque;

-- 1. Lire toutes les lignes
SELECT * FROM livres;

-- 2. Filtrer et trier
SELECT titre, annee
FROM livres
WHERE annee > 1950
ORDER BY annee DESC;

-- 3. Jointure : chaque livre avec le nom de son auteur
SELECT l.titre, a.nom AS auteur, l.annee
FROM livres l
JOIN auteurs a ON a.id = l.auteur_id;

-- 4. Ajouter une ligne
INSERT INTO auteurs (nom, pays) VALUES ('Mohamed Choukri', 'Maroc');

-- 5. Modifier une ligne (toujours avec un WHERE !)
UPDATE auteurs SET pays = 'Algérie / France' WHERE nom = 'Albert Camus';

-- 6. Supprimer une ligne (toujours avec un WHERE !)
DELETE FROM auteurs WHERE nom = 'Mohamed Choukri';

-- 7. Créer une nouvelle table
CREATE TABLE IF NOT EXISTS emprunts (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  livre_id    INT NOT NULL,
  emprunteur  VARCHAR(100) NOT NULL,
  date_sortie DATE NOT NULL DEFAULT (CURRENT_DATE),
  FOREIGN KEY (livre_id) REFERENCES livres(id)
);

-- 8. Compter
SELECT a.nom, COUNT(l.id) AS nb_livres
FROM auteurs a
LEFT JOIN livres l ON l.auteur_id = a.id
GROUP BY a.nom;
