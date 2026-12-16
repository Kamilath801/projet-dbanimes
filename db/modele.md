# Modèle de données (Neo4j)

## Nœuds
| Label | Propriétés | Nombre |
| --- | --- | --- |
| Anime | id, titre, titre_anglais, type, episodes, debut_diffusion, saison, annee, source, duree_min, classification, note_moyenne, rang, popularite, membres, favoris | 16 214 |
| Utilisateur | id | 3 000 |
| Genre | nom | 41 |
| Studio | nom | 676 |

## Relations
| Relation | Propriétés | Nombre |
| --- | --- | --- |
| (Utilisateur)-[:A_NOTE]->(Anime) | note (1 à 10) | 644 129 |
| (Anime)-[:A_POUR_GENRE]->(Genre) | — | 48 117 |
| (Anime)-[:PRODUIT_PAR]->(Studio) | — | 10 851 |

## Contraintes
Unicité sur Anime.id, Utilisateur.id, Genre.nom et Studio.nom : elles empêchent les doublons
et créent un index qui rend les MATCH rapides (import des notes, recherche d'un anime).

## Justification des choix
- La note est une propriété de la relation A_NOTE : elle décrit le lien entre un utilisateur et un anime.
  Les recommandations (questions 1 à 3) suivent ce chemin Anime ← A_NOTE ← Utilisateur → A_NOTE → Anime,
  en filtrant sur la note (≥ 8).
- Genre est un nœud et pas une liste : la question 5 part d'un genre, qui devient un point d'entrée.
- Studio est un nœud : la question 4 compare les publics de deux studios via les anime qu'ils produisent.
- Les dates de diffusion restent en texte, car certaines sont incomplètes (« 2001-09 »).
- Les producteurs, le titre japonais et la date de fin ne sont pas importés : aucune question ne les utilise.
- Les cellules vides ne créent pas de propriété (5 123 anime n'ont pas de note_moyenne).