# Gestion des livraisons

## Présentation du projet

Application web de gestion des livraisons permettant de gérer les livreurs et les livraisons à l'aide d'une base de données MySQL et d'une interface web développée en PHP, HTML et CSS.

## Objectifs

- Concevoir une base de données relationnelle.
- Gérer les livreurs et les livraisons.
- Manipuler les données avec des requêtes SQL.
- Connecter PHP à MySQL avec PDO.
- Créer une interface de saisie des livraisons.
- Enregistrer les livraisons depuis un formulaire web.

## Technologies utilisées

- MySQL 8.4
- PHP 8.5
- HTML5
- CSS3
- PDO
- Apache
- Docker
- Docker Compose

## Base de données

La base de données `delivery_services` contient deux tables.

### Table `couriers`

| Colonne | Description |
|---|---|
| id | Identifiant du livreur |
| name | Nom du livreur |
| phone | Numéro de téléphone |
| vehicle_type | Type de véhicule |
| description | Description du livreur |

### Table `deliveries`

| Colonne | Description |
|---|---|
| id | Identifiant de la livraison |
| order_reference | Référence de la commande |
| description | Description de la livraison |
| amount | Montant de la livraison |
| status | Statut de la livraison |
| delivery_date | Date de livraison |
| courier_id | Identifiant du livreur associé |

La colonne `courier_id` est une clé étrangère qui référence la colonne `id` de la table `couriers`.

Un livreur peut être associé à plusieurs livraisons.

## Fonctionnalités

- Affichage des livraisons.
- Filtrage par statut, montant, date et livreur.
- Tri des livraisons.
- Calcul des montants avec les fonctions d'agrégation SQL.
- Connexion à la base de données avec PDO.
- Formulaire d'ajout de livraison.
- Sélection du statut et du livreur.
- Insertion des données avec des requêtes préparées.

## Structure du projet

```text
mysql-docker/
├── init/
├── src/
│   ├── db.php
│   └── index.php
├── .env
├── compose.yaml
├── Dockerfile
└── README.md
```

- `init/` : scripts d'initialisation SQL.
- `db.php` : connexion à la base de données.
- `index.php` : interface web et traitement du formulaire.
- `.env` : variables d'environnement.
- `compose.yaml` : configuration des services Docker.
- `Dockerfile` : configuration de l'environnement PHP.

## Installation et démarrage

### Prérequis

- Docker
- Docker Compose

### Démarrer les conteneurs

```bash
docker compose up -d --build
```

### Vérifier les conteneurs

```bash
docker compose ps
```

### Accéder à l'application

Ouvrir dans le navigateur :

http://localhost:8080/index.php

### Accéder à MySQL

```bash
docker exec -it mysql-dev mysql -u dev -p
```

Sélectionner la base de données :

```sql
USE delivery_services;
```

Afficher les livraisons :

```sql
SELECT * FROM deliveries;
```