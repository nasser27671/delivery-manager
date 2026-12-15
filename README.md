# Delivery Manager — MySQL

## Présentation du projet

Ce projet consiste à concevoir et exploiter une base de données MySQL pour une entreprise de livraison. Elle permet de gérer les livreurs, leurs livraisons, les montants, les dates et les statuts des commandes.

**Avancement : Jour 2 — Mardi 15 décembre 2026 (en cours).**

## Technologies utilisées

- MySQL 8.4
- SQL
- Docker et Docker Compose
- Visual Studio Code
- Git

## Structure du projet

```text
delivery_manager/
├── .env
├── compose.yaml
├── database.sql
├── data.sql
├── queries.sql
├── ERD.png
└── README.md
```

| Fichier | Rôle |
|---|---|
| `.env` | Variables d'environnement et configuration |
| `compose.yaml` | Configuration Docker Compose |
| `database.sql` | Création de la base et des tables |
| `data.sql` | Insertion, modification et suppression des données |
| `queries.sql` | Recherche, filtrage et statistiques (jours suivants) |
| `ERD.png` | Diagramme entité-relation |
| `README.md` | Documentation du projet |

## Jour 1 — Conception de la base de données

### Diagramme entité-relation (ERD)

![Diagramme entité-relation](./ERD.png)

La relation entre `couriers` et `deliveries` est de type **1-N** : un livreur peut effectuer zéro ou plusieurs livraisons, tandis qu'une livraison appartient à un seul livreur. La clé étrangère `courier_id` se trouve donc dans la table `deliveries`.

### Connexion à MySQL avec Docker

Commandes exécutées dans le terminal :

```bash
docker ps
cd ~/Downloads/mysql-docker-kit/mysql-docker
docker exec -it mysql-dev mysql -u dev -p
```

Le conteneur `mysql-dev` utilise l'image `mysql:8.4`. La connexion a réussi après plusieurs tentatives de mot de passe.

### Création et sélection de la base

```sql
SHOW DATABASES;
CREATE DATABASE delivery_services;
SHOW DATABASES;
USE delivery_services;
SELECT DATABASE();
```

### Création de la table couriers

```sql
CREATE TABLE couriers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,
    description TEXT
);
```

### Création de la table deliveries

```sql
CREATE TABLE deliveries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_reference VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    status ENUM('pending', 'delivered') NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,
    CONSTRAINT fk_deliveries_courier
        FOREIGN KEY (courier_id) REFERENCES couriers(id)
);
```

### Vérification de la structure

```sql
SHOW TABLES;
DESCRIBE couriers;
DESCRIBE deliveries;
```

### Choix des types et contraintes

- `INT AUTO_INCREMENT PRIMARY KEY` : identifiant unique généré automatiquement.
- `VARCHAR` : chaînes de longueur variable, notamment les téléphones pour conserver le zéro initial.
- `TEXT` : descriptions de longueur variable.
- `DECIMAL(10,2)` : montants précis à deux décimales.
- `DATE` : date sans heure.
- `ENUM` : limitation des véhicules et des statuts aux valeurs autorisées.
- `NOT NULL` : champs obligatoires.
- `UNIQUE` : noms des livreurs uniques.
- `CHECK (amount > 0)` : montant strictement positif.
- `FOREIGN KEY` : garantit que chaque livraison référence un livreur existant.

Aucune action `ON DELETE` ou `ON UPDATE` explicite n'a été définie : MySQL refuse par défaut la suppression ou la modification d'une clé parent référencée.

## Jour 2 — Insertion, modification et suppression

### 1. Insertion des livreurs

Les livreurs sont insérés avant les livraisons afin de respecter la clé étrangère.

```sql
INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES ('Ahmed Amrani', '0612345678', 'motorcycle', 'Experienced delivery courier');

SELECT * FROM couriers;

INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
('Youssef Karim', '0623456789', 'car', 'Experienced driver'),
('Sara Benali', '0634567890', 'motorcycle', 'Fast delivery courier'),
('Omar Haddad', '0645678901', 'car', 'City delivery driver'),
('Salma Idrissi', '0656789012', 'motorcycle', 'Reliable courier'),
('Mehdi Alaoui', '0667890123', 'car', 'Professional driver');

SELECT * FROM couriers;
```

Résultat : 6 livreurs, dont 3 à moto et 3 en voiture. Mehdi Alaoui (id 6) ne possède aucune livraison.

### 2. Insertion des livraisons

Commandes réussies dans le terminal, dans leur ordre d'exécution :

```sql
SELECT * FROM deliveries;

INSERT INTO deliveries (id, order_reference, description, amount, status, delivery_date, courier_id)
VALUES (1, 'ORD-001', 'clavier', 2, 'delivered', '2026-09-08', 1);

INSERT INTO deliveries (id, order_reference, description, amount, status, delivery_date, courier_id)
VALUES (2, 'ORD-002', 'souris', 5, 'pending', '2026-10-20', 1);

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id)
VALUES ('ORD-003', 'mic', 2, 'pending', '2023-08-10', 2);

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id)
VALUES ('ORD-004', 'monitor', 10, 'delivered', '2025-07-10', 1);

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id)
VALUES ('ORD-005', 'mousepad', 1, 'delivered', '2026-12-15', 1);

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id)
VALUES ('ORD-006', 'gpu', 1, 'pending', '2026-10-12', 3);

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id)
VALUES ('ORD-008', 'cpu', 5, 'pending', '2026-07-10', 3);

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('ORD-009', 'RAM', 4, 'delivered', '2026-01-15', 4),
('ORD-010', 'SSD', 3, 'pending', '2026-02-20', 5),
('ORD-011', 'HDD', 1, 'delivered', '2025-08-10', 1),
('ORD-012', 'WEBCAM', 5, 'delivered', '2024-09-10', 3),
('ORD-013', 'PSU', 2, 'delivered', '2023-10-20', 1),
('ORD-014', 'PRINTER', 5, 'delivered', '2024-04-02', 1),
('ORD-015', 'ROUTER', 3, 'delivered', '2026-09-10', 1),
('ORD-016', 'SPEAKER', 10, 'delivered', '2026-05-20', 1);

SELECT * FROM deliveries;
```

Résultat avant suppression : 15 livraisons. La référence ORD-007 n'a pas été utilisée.

### 3. Modification des livraisons

Mise en majuscules des descriptions et changement du statut de certaines livraisons.

```sql
UPDATE deliveries SET description='CLAVIER' WHERE id = 1;
UPDATE deliveries SET description='SOURIS' WHERE id = 2;
UPDATE deliveries SET description='MIC' WHERE id = 3;
UPDATE deliveries SET description='MONITOR' WHERE id = 4;
UPDATE deliveries SET description='MOUSEPAD' WHERE id = 5;
UPDATE deliveries SET description='GPU', status='delivered' WHERE id = 6;
UPDATE deliveries SET description='CPU', status='delivered' WHERE id = 6;
UPDATE deliveries SET description='CPU', status='delivered' WHERE id = 7;

SELECT * FROM deliveries;
```

La clause `WHERE` permet de cibler une seule livraison. Sans cette clause, toutes les lignes seraient modifiées.

Remarque : la livraison 6 a été renommée GPU puis CPU. Si ce second changement était involontaire, il reste à le corriger.

### 4. Suppression d'une livraison

Suppression de la livraison SPEAKER (ORD-016), identifiant 15.

```sql
DELETE FROM deliveries WHERE id = 15;
SELECT * FROM deliveries;
```

Résultat : une ligne supprimée, 14 livraisons restantes. Un identifiant supprimé n'est normalement pas réutilisé automatiquement.

### 5. Erreurs rencontrées et corrections

| Erreur rencontrée | Correction |
|---|---|
| Access denied (1045) | Connexion réussie avec le bon mot de passe |
| `CREATE DATABASE delivery_services SHOW DATABASES;` | Séparer les deux instructions avec `;` |
| `PRIMARY_KEY` | `PRIMARY KEY` |
| `REFRENCES` | `REFERENCES` |
| `DESCRIBE couriers,` | `DESCRIBE couriers;` |
| `order_reference_description` | Deux colonnes : `order_reference, description` |
| `INSER` ou `INSET` | `INSERT` |
| `order_refrence` | `order_reference` |
| `INSERT INTO` sans table | Ajouter `deliveries` |
| Nombre de valeurs incorrect (1136) | Respecter le nombre de colonnes |
| Virgules manquantes entre les lignes | Séparer les groupes de valeurs par des virgules |
| Guillemets manquants autour des dates | Utiliser le format `'YYYY-MM-DD'` |
| `SELECT * deliveries` | `SELECT * FROM deliveries;` |
| Virgule avant `WHERE` | Supprimer la virgule finale |
| Virgule manquante entre deux affectations `SET` | Séparer les affectations par une virgule |
| `DELETE FROM deliveres` | `DELETE FROM deliveries` |
| `system clear;` | La commande clear est absente du conteneur |

La commande `\c` a également été utilisée pour annuler une instruction SQL incomplète.

## État actuel de la base

| Indicateur | Résultat |
|---|---:|
| Livreurs | 6 |
| Livreurs sans livraison | 1 |
| Livraisons insérées | 15 |
| Livraisons supprimées | 1 |
| Livraisons restantes | 14 |
| Livraisons effectuées | 11 |
| Livraisons en attente | 3 |
| Montant minimal (DH) | 1.00 |
| Montant maximal (DH) | 10.00 |

Les données sont réparties entre 2023 et 2026. Les montants doivent encore être diversifiés pour répondre aux exigences du brief.

## Ordre d'exécution des scripts

Depuis le dossier du projet, ouvrir une session MySQL :

```bash
docker exec -it mysql-dev mysql -u dev -p
```

Pour exécuter les fichiers depuis la machine hôte, les commandes suivantes sont proposées (non encore testées) :

```bash
mysql -h 127.0.0.1 -P 3306 -u dev -p < database.sql
mysql -h 127.0.0.1 -P 3306 -u dev -p < data.sql
# A partir du jour 3, lorsque queries.sql sera prêt :
mysql -h 127.0.0.1 -P 3306 -u dev -p delivery_services < queries.sql
```

Ces commandes nécessitent un client MySQL installé sur la machine hôte. Les scripts de création et de données doivent sélectionner la bonne base. Attention : si `database.sql` contient `DROP DATABASE`, sa réexécution effacera les données existantes.

## Checklist — Jour 2

- [x] Au moins 6 livreurs, dont 1 sans livraison.
- [x] Deux types de véhicules : motorcycle et car.
- [x] Plusieurs mois et deux statuts représentés.
- [x] Modification et suppression exécutées et vérifiées dans MySQL.
- [ ] Ajouter au moins 16 livraisons pour atteindre 30 lignes restantes.
- [ ] Diversifier les montants : 50 DH, montants moyens et plusieurs montants supérieurs à 500 DH.
- [ ] Prévoir un livreur dont le total dépasse 5 000 DH.
- [ ] Prévoir des descriptions facultatives vides pour certains livreurs.
- [ ] Prévoir des mots-clés récurrents dans les descriptions.
- [ ] Vérifier que les commandes sont enregistrées et commentées dans data.sql.
- [ ] Tester database.sql puis data.sql sur une base vide.
- [ ] Effectuer les commits et le push Git.

## Planning

| Jour | Objectif | État |
|---|---|---|
| 1 — 14/12 | ERD et création de la base | Structure créée ; tests de contraintes à confirmer |
| 2 — 15/12 | Insertion, modification et suppression | En cours |
| 3 — 16/12 | 10 requêtes de recherche et filtrage | À faire |
| 4 — 17/12 | 9 requêtes statistiques et finalisation | À faire |
| 5 — 18/12 | Bonus et soumission | À faire |

## Conclusion

La base de données est créée et fonctionnelle dans MySQL. Les opérations d'insertion, de consultation, de modification et de suppression ont été pratiquées. La prochaine étape consiste à compléter le jeu de données et à vérifier les scripts avant de passer aux requêtes de recherche et de filtrage.
