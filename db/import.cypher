// Contraintes
CREATE CONSTRAINT IF NOT EXISTS FOR (a:Anime) REQUIRE a.id IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (u:Utilisateur) REQUIRE u.id IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (g:Genre) REQUIRE g.nom IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (s:Studio) REQUIRE s.nom IS UNIQUE;

// Étape 2 : anime
LOAD CSV WITH HEADERS FROM 'file:///anime.csv' AS l
CREATE (:Anime {
  id: toInteger(l.id),
  titre: l.titre,
  titre_anglais: l.titre_anglais,
  type: l.type,
  episodes: toInteger(l.episodes),
  debut_diffusion: l.debut_diffusion,
  saison: l.saison,
  annee: toInteger(l.annee),
  source: l.source,
  duree_min: toInteger(l.duree_min),
  classification: l.classification,
  note_moyenne: toFloat(l.note_moyenne),
  rang: toInteger(l.rang),
  popularite: toInteger(l.popularite),
  membres: toInteger(l.membres),
  favoris: toInteger(l.favoris)
});

// Étape 3 : genres
LOAD CSV WITH HEADERS FROM 'file:///anime.csv' AS l
MATCH (a:Anime {id: toInteger(l.id)})
UNWIND split(l.genres, '|') AS nomGenre
MERGE (g:Genre {nom: nomGenre})
MERGE (a)-[:A_POUR_GENRE]->(g);

// Étape 3 : studios
LOAD CSV WITH HEADERS FROM 'file:///anime.csv' AS l
MATCH (a:Anime {id: toInteger(l.id)})
UNWIND split(l.studios, '|') AS nomStudio
MERGE (s:Studio {nom: nomStudio})
MERGE (a)-[:PRODUIT_PAR]->(s);

// Étape 4 : notes
LOAD CSV WITH HEADERS FROM 'file:///notes.csv' AS l
CALL {
  WITH l
  MATCH (a:Anime {id: toInteger(l.anime)})
  MERGE (u:Utilisateur {id: toInteger(l.utilisateur)})
  CREATE (u)-[:A_NOTE {note: toInteger(l.note)}]->(a)
} IN TRANSACTIONS OF 10000 ROWS;