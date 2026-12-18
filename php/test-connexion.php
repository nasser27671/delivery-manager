<?php
// Test de connexion PHP (PDO) vers MySQL qui tourne dans Docker.
// Lancer depuis le dossier du projet :  php php/test-connexion.php

$host = '127.0.0.1';      // PAS "localhost" (voir le guide, problème P3)
$port = 3306;             // la valeur de MYSQL_PORT dans .env
$db   = 'bibliotheque';
$user = 'dev';
$pass = 'dev_secret_123';

$dsn = "mysql:host=$host;port=$port;dbname=$db;charset=utf8mb4";

try {
    $pdo = new PDO($dsn, $user, $pass, [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);
    echo "Connexion OK !" . PHP_EOL;

    $stmt = $pdo->query('SELECT titre, annee FROM livres ORDER BY annee');
    foreach ($stmt as $livre) {
        echo "- {$livre['titre']} ({$livre['annee']})" . PHP_EOL;
    }
} catch (PDOException $e) {
    echo "Erreur de connexion : " . $e->getMessage() . PHP_EOL;
}
