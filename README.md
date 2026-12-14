# projet-dbanimes

Application web de recommandation d'anime (R5.10, sujet 5) : à partir des titres qu'un utilisateur aime, elle propose les prochains à regarder et explique d'où vient chaque recommandation.

- Base principale : Neo4j 5.26 (graphe)
- Base complémentaire : Redis 7 (cache des recommandations)
- Groupe : ALIDOU Kamilath, FOGNE Stéphane

Source des données : MyAnimeList Database 2020, Hernan4444 (GitHub).

## Prérequis

Docker et Docker Compose.

## Lancer le projet

```bash
cp .env.example .env        # puis choisir un mot de passe
docker compose up -d
```

- Neo4j Browser : http://localhost:7474 (utilisateur `neo4j`)
- Redis : port 6379

## Importer les données

```bash
docker compose exec neo4j cypher-shell -u neo4j -p motdepasse -f /scripts/import.cypher
```

Résultat attendu : 16 214 anime, 3 000 utilisateurs, 644 129 notes.

## Organisation

| Dossier | Contenu |
| --- | --- |
| `donnees/` | CSV fournis (`anime.csv`, `notes.csv`) et leur description |
| `db/` | Modèle (`modele.md`), script d'import, requêtes (`requetes/`, `requetes.md`) |
| `app/` | Application web (backend et frontend) |
| `docs/` | Contrat d'API, maquettes, support de soutenance |
