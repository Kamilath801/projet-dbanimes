# Jeu de données du sujet Anime

Ce dossier contient les données du sujet 5 du projet R5.10, construit le 2026-12-12. Elles viennent du jeu « MyAnimeList Database 2020 », publié par l’utilisateur Hernan4444 sur [GitHub](https://github.com/Hernan4444/MyAnimeList-Database) et [Kaggle](https://www.kaggle.com/hernan4444/anime-recommendation-database-2020). Ce jeu a été collecté sur le site MyAnimeList en 2020. Les anime sortis ensuite n'y figurent pas ou seulement sous forme d'annonce sans note. Les contenus pour adultes ont été retirés, soit 1 348 anime.

Les données ne sont chargées dans aucune base. Le choix du SGBD, la structure et le script d'import font partie de votre travail.

## Fichiers

| Fichier | Contenu | Volume |
| --- | --- | --- |
| `anime.csv` | Le catalogue, un anime par ligne | 16 214 lignes |
| `notes.csv` | Les notes données par un échantillon d'utilisateurs | 644 129 lignes, 3 000 utilisateurs |

Les fichiers sont en UTF-8 avec une virgule comme séparateur. Dans `anime.csv`, les colonnes qui contiennent une liste utilisent la barre verticale, par exemple `Action|Adventure|Comedy`. Une cellule vide signifie que l'information est inconnue.

## anime.csv

| Colonne | Description |
| --- | --- |
| `id` | Identifiant MyAnimeList. La page de l'anime est `https://myanimelist.net/anime/` suivi de cet identifiant |
| `titre`, `titre_anglais`, `titre_japonais` | Titre principal (souvent en japonais transcrit), titre anglais et titre en japonais |
| `type` | `TV`, `Movie`, `OVA`, `ONA`, `Special` ou `Music` |
| `episodes` | Nombre d'épisodes |
| `debut_diffusion`, `fin_diffusion` | Dates de diffusion, au format AAAA-MM-JJ, ou AAAA-MM et AAAA quand la date est moins précise |
| `saison`, `annee` | Saison de sortie (`hiver`, `printemps`, `été`, `automne`) et année |
| `genres` | Liste des genres, en anglais comme sur MyAnimeList |
| `studios`, `producteurs` | Listes des studios d'animation et des producteurs |
| `source` | Œuvre d'origine (`Manga`, `Light novel`, `Original`, `Game`...) |
| `duree_min` | Durée d'un épisode en minutes |
| `classification` | Classification par âge, par exemple `PG-13 - Teens 13 or older` |
| `note_moyenne` | Note moyenne sur 10 donnée par les membres de MyAnimeList, vide pour 5 123 anime trop peu notés |
| `rang`, `popularite` | Rang selon la note et rang selon le nombre de membres (1 est le meilleur) |
| `membres`, `favoris` | Nombre de membres qui ont l'anime dans leur liste et nombre de membres qui l'ont en favori |

Le catalogue va de 1917 à 2022. Types : TV (4 996), Movie (3 031), OVA (2 600), Special (2 195), ONA (1 886), Music (1 469), inconnu (37). Genres les plus fréquents : Comedy (5 975), Action (3 846), Fantasy (3 202), Adventure (2 942), Kids (2 665), Drama (2 589), Sci-Fi (2 551), Music (2 241), Shounen (2 003), Slice of Life (1 912), Romance (1 852), School (1 577).

## notes.csv

| Colonne | Description |
| --- | --- |
| `utilisateur` | Identifiant anonyme de l'utilisateur, de 1 à 3 000 |
| `anime` | Identifiant de l'anime, qui renvoie à la colonne `id` de `anime.csv` |
| `note` | Note de 1 à 10 donnée par l'utilisateur |

Le jeu d'origine compte 57 millions de notes. Seules les notes d'anime que l'utilisateur a regardés en entier y figurent. L'échantillon garde 3 000 utilisateurs tirés au hasard parmi les 264 537 qui ont noté au moins 20 anime du catalogue, avec toutes leurs notes. Il couvre 9 873 anime différents.

Répartition des notes, de 10 à 1 : 10 (71 986), 9 (108 053), 8 (164 962), 7 (152 727), 6 (77 690), 5 (37 974), 4 (16 261), 3 (7 424), 2 (4 115), 1 (2 937).

## Points d'attention

Une même œuvre a souvent plusieurs entrées, une par saison, film ou épisode spécial. Les recommandations doivent en tenir compte pour ne pas proposer la saison 2 d'un anime déjà vu.

Les anime très populaires reçoivent beaucoup de notes et dominent les recommandations naïves. Il peut être intéressant de corriger ce biais.

## Licence

Les données ont été collectées sur MyAnimeList par l'auteur du jeu et sont réservées à un usage pédagogique. Citez la source sous la forme « Source : MyAnimeList Database 2020, Hernan4444 (GitHub) ».
