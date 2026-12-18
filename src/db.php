<?php

$host = getenv("MYSQL_HOST");
$dbname = getenv("MYSQL_DATABASE");
$username = getenv("MYSQL_USER");
$password = getenv("MYSQL_PASSWORD");

$pdo = new PDO(
    "mysql:host=$host;port=3306;dbname=$dbname;charset=utf8mb4",
    $username,
    $password
);
?>
