# Delivery Manager

## Présentation du projet

Delivery Manager est un projet de gestion des services de livraison
utilisant une base de données relationnelle MySQL.

L'objectif est de centraliser la gestion des livreurs et des livraisons,
tout en garantissant l'intégrité et la cohérence des données.

## Objectifs

- Gérer les informations des livreurs.
- Enregistrer et gérer les livraisons.
- Suivre le statut des livraisons.
- Associer chaque livraison à un livreur.
- Garantir l'intégrité des données.
- Exploiter les données à l'aide de requêtes SQL.

## Technologies utilisées

- MySQL 8.4
- SQL
- Docker
- Docker Compose
- Git
- GitHub

## Structure du projet

```text
delivery_manager/
├── compose.yaml
├── database.sql
├── data.sql
├── queries.sql
├── ERD.png
└── README.md
```

| Fichier | Description |
|---|---|
| compose.yaml | Configuration de l'environnement Docker |
| database.sql | Création de la base de données et des tables |
| data.sql | Insertion des données de test |
| queries.sql | Requêtes SQL d'exploitation des données |
| ERD.png | Diagramme entité-relation |
| README.md | Documentation du projet |

## Modélisation de la base de données

La base de données `delivery_services` contient deux tables :
`couriers` et `deliveries`.

![Diagramme entité-relation](ERD.png)

### Table couriers

| Champ | Type | Contraintes |
|---|---|---|
| id | INT | PRIMARY KEY, AUTO_INCREMENT |
| name | VARCHAR(100) | NOT NULL, UNIQUE |
| phone | VARCHAR(20) | NOT NULL |
| vehicle_type | ENUM | motorcycle, car, NOT NULL |
| description | TEXT | NULL autorisé |

### Table deliveries

| Champ | Type | Contraintes |
|---|---|---|
| id | INT | PRIMARY KEY, AUTO_INCREMENT |
| order_reference | VARCHAR(50) | NOT NULL |
| description | TEXT | NOT NULL |
| amount | DECIMAL(10,2) | NOT NULL, CHECK (amount > 0) |
| status | ENUM | pending, delivered, NOT NULL |
| delivery_date | DATE | NOT NULL |
| courier_id | INT | FOREIGN KEY, NOT NULL |

### Relation entre les tables

La relation entre les tables est de type One-to-Many (1:N).

- Un livreur peut effectuer plusieurs livraisons.
- Une livraison appartient à un seul livreur.
- La clé étrangère `courier_id` référence `couriers(id)`.

## Installation et utilisation

### Prérequis

- Docker
- Docker Compose
- Git

### Démarrage de l'environnement

```bash
docker compose up -d
```

### Vérification du conteneur

```bash
docker ps
```

### Connexion à MySQL

```bash
docker exec -it mysql-dev mysql -u dev -p
```

### Sélection de la base de données

```sql
USE delivery_services;
```

### Vérification des tables

```sql
SHOW TABLES;
```

### Consultation des données

```sql
SELECT * FROM couriers;
SELECT * FROM deliveries;
```

## Jeu de données

La base de données contient actuellement :

- 6 livreurs.
- 30 livraisons.
- Des livraisons avec différents montants.
- Des livraisons réparties sur plusieurs années.
- Des livraisons en attente et livrées.
- Des livreurs avec et sans description.
- Un livreur sans livraison.

## Opérations CRUD

Les opérations suivantes ont été réalisées et testées :

- CREATE : insertion de nouvelles données avec INSERT.
- READ : consultation des données avec SELECT.
- UPDATE : modification des données existantes.
- DELETE : suppression de données.

## Validation des contraintes

| Test | Résultat |
|---|---|
| Insertion sans nom de livreur | Refusée |
| Insertion d'un nom déjà existant | Refusée |
| Type de véhicule invalide | Refusé |
| Montant égal à zéro | Refusé |
| Statut de livraison invalide | Refusé |
| Identifiant de livreur inexistant | Refusé |
| Description de livreur NULL | Acceptée |
| Insertion de données valides | Acceptée |

Ces tests permettent de vérifier le bon fonctionnement
des contraintes et l'intégrité référentielle.