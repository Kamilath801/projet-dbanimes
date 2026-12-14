# AGENTS.md

## Projet
Application web qui recommande des anime à partir des titres qu'un utilisateur aime, en expliquant chaque recommandation, sur le jeu de données MyAnimeList 2020 (sujet 5 du projet R5.10).

## Stack
- Base Neo4j 5.26 (principale) et Redis 7 (cache), lancées par docker-compose
- Backend : à préciser (langage et framework)
- Frontend : à préciser (framework)

## Commandes
- Lancer le projet avec `docker compose up -d`
- Importer les données avec `docker compose exec neo4j cypher-shell -u neo4j -p motdepasse -f /scripts/import.cypher`
- Lancer les tests avec : à préciser

## Données
- Le modèle est décrit dans db/modele.md
- Les requêtes sont dans db/requetes/, une par fichier
- Le backend les charge sans les modifier
- Le contrat d'API est dans docs/api.md

## Interdictions
- Ne jamais créer, modifier ou supprimer un fichier dans db/ ou donnees/
- Ne jamais écrire de requête Cypher, signaler plutôt celle qui semble fausse
- Ne jamais commiter de secret, utiliser un fichier .env ignoré par Git

## Conventions
- Code et commentaires en français, noms de fichiers en minuscules
- Chaque fonctionnalité est livrée avec un test
- Chaque message de commit commence par [IA]
