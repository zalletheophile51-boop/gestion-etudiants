# projet-java
# Gestion des étudiants — Base de données
Prérequis : Docker Desktop.
Démarrer : `docker compose up -d`
Se connecter : `docker compose exec db psql -U postgres -d gestion_etudiants`
Repartir de zéro (EFFACE les données) : `docker compose down -v` puis `docker compose up -d`
Connexion backend : jdbc:postgresql://localhost:5432/gestion_etudiants (user : postgres)
