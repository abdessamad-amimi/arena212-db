-- liste de tous les joueurs
SELECT * FROM joueurs;

-- le pseudo et la ville de chaque joueurs
SELECT pseudo, ville FROM joueurs;

-- la liste des villes, sans doublon
SELECT DISTINCT ville FROM joueurs;

-- les tournois à venir
SELECT * FROM tournois WHERE statut = "avenir";

-- les joueurs de casablanca et rabat
SELECT * FROM joueurs WHERE ville IN ("Casablanca", "Rabat");

-- liste des tournoi dont prizePool > 5000
SELECT * FROM tournois WHERE prizePool > 5000;

-- liste des tournois du mois decembre
SELECT * FROM tournois WHERE dateTournoi BETWEEN "2026-12-1" AND "2026-12-31";

-- les joueurs dont le pseudo contient « king ».
SELECT * FROM joueurs WHERE pseudo LIKE "%king%";

-- les tournois du plus récent au plus ancien
SELECT * FROM tournois ORDER BY dateTournoi DESC;

-- le top 3 des plus gros prize pools
SELECT * FROM tournois ORDER BY prizePool DESC LIMIT 3;

-- les 5 derniers joueurs inscrits sur la plateforme
SELECT * FROM joueurs ORDER BY dateInscription DESC LIMIT 5;

-- le nombre total de joueurs
SELECT COUNT(*) AS Total_Joueurs FROM joueurs;

-- le prize pool total, moyen, minimum et maximum
SELECT
    SUM(prizePool) AS Total,
    AVG(prizePool) AS Moyenne,
    MAX(prizePool) AS Maximum,
    MIN(prizePool) AS Minimum
FROM tournois ;

-- combien de joueurs sont inscrits au tournoi n°1
SELECT COUNT(*) AS Total FROM inscriptions WHERE tournoi_id = 1;

-- le nombre de joueurs par ville
SELECT ville, COUNT(*) AS TOTAL FROM joueurs GROUP BY ville;

--le nombre de tournois par jeu
SELECT idJeu, COUNT(*) AS TOTAL FROM tournois GROUP BY idJeu;

-- les villes qui comptent au moins 3 joueurs
SELECT ville, COUNT(*) AS TOTAL FROM joueurs GROUP BY ville HAVING TOTAL >= 3;

-- la liste des tournois avec le titre du jeu associé
SELECT t.nom, j.titre FROM tournois t
    INNER JOIN jeux j
        ON j.identifiant = t.identifiant;

-- les pseudos des joueurs inscrits à un tournoi donné
SELECT j.pseudo, t.nom FROM inscriptions i
    INNER JOIN joueurs j
        ON i.joueur_id = j.identifiant
    INNER JOIN tournois t
        ON i.tournoi_id = t.identifiant;

-- le pseudo de chaque joueur, le nom des tournois auxquels il participe et le titre des jeux associés
SELECT j.pseudo, je.titre, t.nom FROM inscriptions i
    INNER JOIN joueurs j
        ON i.joueur_id = j.identifiant
    INNER JOIN tournois t
        ON i.tournoi_id = t.identifiant
    INNER JOIN jeux je
        ON je.identifiant = t.idJeu
    ORDER BY j.pseudo ASC;

-- les joueurs inscrits aux tournois à venir, avec le nom et la date de chaque tournoi
SELECT j.nomComplet, t.nom, t.dateTournoi, t.statut FROM inscriptions i
    INNER JOIN joueurs j
        ON j.identifiant = i.joueur_id
    INNER JOIN tournois t
        ON t.identifiant = i.tournoi_id
    WHERE t.statut = "avenir";

-- les gagnants des tournois terminés, avec leur pseudo, le nom du tournoi et les points remportés
SELECT j.pseudo, t.nom, i.PointsGagnes FROM inscriptions i
    INNER JOIN joueurs j
        ON j.identifiant = i.joueur_id
    INNER JOIN tournois t
        ON t.identifiant = i.tournoi_id
    WHERE t.statut = "termine" AND i.classementFinal = 1;

-- le nombre d'inscrits de chaque tournoi, y compris les tournois sans inscrit
SELECT t.nom, COUNT(i.tournoi_id) AS Total_inscrit FROM inscriptions i
    RIGHT JOIN tournois t
        ON t.identifiant = i.tournoi_id
    GROUP BY t.identifiant
    ORDER BY Total_inscrit DESC;

--  le nombre de tournois organisés pour chaque jeu, y compris les jeux sans tournoi
SELECT je.titre, COUNT(t.idJeu) AS N_tournois FROM tournois t
    RIGHT JOIN jeux je
        ON je.identifiant = t.idJeu
    GROUP BY je.identifiant;

-- le nombre de participations de chaque joueur, y compris les joueurs n'ayant jamais participé
SELECT j.nomComplet As nom_complet, COUNT(i.joueur_id) AS N_participations FROM inscriptions i
    RIGHT JOIN joueurs j
        ON j.identifiant = i.joueur_id
    GROUP BY j.identifiant;

-- identifier les joueurs ayant participé à au moins 3 tournois terminés
SELECT j.nomComplet, COUNT(i.joueur_id) AS N_participation FROM inscriptions i
    INNER JOIN joueurs j
        ON j.identifiant = i.joueur_id
    GROUP BY j.identifiant
    HAVING N_participation >= 3;

-- connaître le nombre total de points remportés par les joueurs de chaque ville
SELECT j.ville, SUM(COALESCE(i.PointsGagnes, 0)) AS point_gagnés FROM
    inscriptions i RIGHT JOIN joueurs j
        ON i.joueur_id = j.identifiant
    GROUP BY j.ville;

-- connaître le prize pool total des tournois pour chaque jeu
SELECT j.nomComplet, SUM(COALESCE(t.prizePool, 0)) FROM inscriptions i
    INNER JOIN tournois t ON t.identifiant = i.tournoi_id
    INNER JOIN joueurs j ON j.identifiant = i.joueur_id
    