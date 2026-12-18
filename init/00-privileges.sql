-- Exécuté UNE SEULE FOIS, à la toute première création de la base.
-- Donne à l'utilisateur "dev" le droit de créer ses propres bases.
-- (Acceptable uniquement pour un environnement local de développement.)
GRANT ALL PRIVILEGES ON *.* TO 'dev'@'%';
FLUSH PRIVILEGES;
