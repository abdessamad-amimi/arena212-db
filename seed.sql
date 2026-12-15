USE arena212_db;

INSERT INTO
    jeux (identifiant, titre, genre, plateforme)
VALUES
    (1, 'Valorant', 'FPS', 'PC'),
    (2, 'Counter-Strike 2', 'FPS', 'PC'),
    (3, 'EA Sports FC 26', 'Sport', 'Console'),
    (4, 'Street Fighter 6', 'Combat', 'Console'),
    (5, 'Fortnite', 'Battle Royale', 'PC'),
    (6, 'PUBG Mobile', 'Battle Royale', 'Mobile'),
    (7, 'Mario Kart 8', 'Course', 'Console'),
    (8, 'League of Legends', 'MOBA', 'PC');

INSERT INTO
    joueurs (
        identifiant,
        pseudo,
        nomComplet,
        email,
        ville,
        dateNaissance,
        dateInscription
    )
VALUES
    -- Casablanca
    (
        1,
        'king_ali',
        'Ali Bennani',
        'ali.bennani@mail.ma',
        'Casablanca',
        '2002-03-14',
        '2026-09-01'
    ),
    (
        2,
        'sara_fps',
        'Sara El Amrani',
        'sara.elamrani@mail.ma',
        'Casablanca',
        '2001-07-22',
        '2026-09-03'
    ),
    (
        3,
        'ghost_yass',
        'Yassine Idrissi',
        'yassine.idrissi@mail.ma',
        'Casablanca',
        '2003-11-05',
        '2026-09-10'
    ),
    (
        4,
        'nour_gamer',
        'Nour Tazi',
        'nour.tazi@mail.ma',
        'Casablanca',
        NULL,
        '2026-09-15'
    ),
    (
        5,
        'dark_king',
        'Omar Alaoui',
        'omar.alaoui@mail.ma',
        'Casablanca',
        '2000-01-30',
        '2026-09-20'
    ),
    -- Rabat
    (
        6,
        'rabat_ninja',
        'Hamza Berrada',
        'hamza.berrada@mail.ma',
        'Rabat',
        '2002-05-18',
        '2026-09-05'
    ),
    (
        7,
        'lina_pro',
        'Lina Chraibi',
        'lina.chraibi@mail.ma',
        'Rabat',
        '2004-02-09',
        '2026-09-12'
    ),
    (
        8,
        'zak_attack',
        'Zakaria Fassi',
        'zakaria.fassi@mail.ma',
        'Rabat',
        '2001-12-25',
        '2026-09-25'
    ),
    (
        9,
        'imane_xo',
        'Imane Lahlou',
        'imane.lahlou@mail.ma',
        'Rabat',
        NULL,
        '2026-10-02'
    ),
    -- Tanger
    (
        10,
        'tanja_wolf',
        'Mehdi Benkirane',
        'mehdi.benkirane@mail.ma',
        'Tanger',
        '2002-08-11',
        '2026-09-07'
    ),
    (
        11,
        'yousra_x',
        'Yousra Meziane',
        'yousra.meziane@mail.ma',
        'Tanger',
        '2003-04-03',
        '2026-09-18'
    ),
    (
        12,
        'strait_sniper',
        'Anas Ouazzani',
        'anas.ouazzani@mail.ma',
        'Tanger',
        '2000-10-21',
        '2026-10-05'
    ),
    (
        13,
        'amine_tng',
        'Amine Zouaki',
        'amine.zouaki@mail.ma',
        'Tanger',
        '2004-06-14',
        '2026-10-10'
    ),
    -- Marrakech
    (
        14,
        'red_city',
        'Soufiane Amrani',
        'soufiane.amrani@mail.ma',
        'Marrakech',
        '2001-09-09',
        '2026-09-08'
    ),
    (
        15,
        'kenza_rush',
        'Kenza Bouazza',
        'kenza.bouazza@mail.ma',
        'Marrakech',
        '2003-01-17',
        '2026-10-12'
    ),
    (
        16,
        'atlas_boss',
        'Reda Lamrani',
        'reda.lamrani@mail.ma',
        'Marrakech',
        NULL,
        '2026-10-20'
    ),
    -- Agadir
    (
        17,
        'souss_storm',
        'Ayoub Hajji',
        'ayoub.hajji@mail.ma',
        'Agadir',
        '2002-12-02',
        '2026-09-22'
    ),
    (
        18,
        'salma_ace',
        'Salma Ouali',
        'salma.ouali@mail.ma',
        'Agadir',
        '2001-03-27',
        '2026-10-25'
    ),
    (
        19,
        'wave_rider',
        'Ilyas Benali',
        'ilyas.benali@mail.ma',
        'Agadir',
        '2004-07-08',
        '2026-11-02'
    ),
    -- Oujda
    (
        20,
        'oujda_blaze',
        'Badr Cherkaoui',
        'badr.cherkaoui@mail.ma',
        'Oujda',
        '2002-02-20',
        '2026-11-10'
    ),
    (
        21,
        'ghofrane_gg',
        'Ghofrane Ziani',
        'ghofrane.ziani@mail.ma',
        'Oujda',
        '2003-09-13',
        '2026-11-18'
    ),
    (
        22,
        'silent_nabil',
        'Nabil Rachidi',
        'nabil.rachidi@mail.ma',
        'Oujda',
        '2000-05-06',
        '2026-11-25'
    );

INSERT INTO tournois (identifiant, nom, idJeu, ville, dateTournoi, prizePool, statut) VALUES
    (1, 'Casablanca Valorant Cup', 1, 'Casablanca', '2026-10-10', 15000, 'termine'),
    (2, 'Rabat CS2 Open',          2, 'Rabat',      '2026-10-24',  8000, 'termine'),
    (3, 'Tanger FC Showdown',      3, 'Tanger',     '2026-11-07',  5000, 'termine'),
    (4, 'Marrakech Fight Night',   4, 'Marrakech',  '2026-11-21',  3000, 'termine'),
    (5, 'Agadir Battle Royale',    5, 'Agadir',     '2026-12-05',  6000, 'termine'),
    (6, 'Oujda Kart Cup',          7, 'Oujda',      '2026-12-14',  2000, 'encours'),
    (7, 'Casablanca Winter MOBA',  8, 'Casablanca', '2026-12-20', 20000, 'avenir'),
    (8, 'Rabat Mobile Clash',      6, 'Rabat',      '2026-12-27',  4000, 'avenir'),
    (9, 'Tanger New Year Cup',     1, 'Tanger',     '2026-12-30', 10000, 'avenir');

INSERT INTO
    inscriptions (
        joueur_id,
        tournoi_id,
        classementFinal,
        pointsGagnes
    )
VALUES
    (1, 1, 1, 100),
    (2, 1, 2, 70),
    (3, 1, 3, 50),
    (5, 1, 4, 30),
    (6, 1, 5, 20),
    (7, 1, 6, 10),
    (10, 1, 7, 5),
    (14, 1, 8, 0),
    (6, 2, 1, 100),
    (1, 2, 2, 70),
    (8, 2, 3, 50),
    (3, 2, 4, 30),
    (10, 2, 5, 20),
    (15, 2, 6, 10),
    (11, 2, 7, 5),
    (17, 2, 8, 0),
    (10, 3, 1, 100),
    (12, 3, 2, 70),
    (2, 3, 3, 50),
    (4, 3, 4, 30),
    (18, 3, 5, 20),
    (13, 3, 6, 10),
    (19, 3, 7, 5),
    (14, 4, 1, 100),
    (5, 4, 2, 70),
    (16, 4, 3, 50),
    (9, 4, 4, 30),
    (17, 4, 5, 20),
    (15, 4, 6, 10),
    (17, 5, 1, 100),
    (19, 5, 2, 70),
    (1, 5, 3, 50),
    (18, 5, 4, 30),
    (6, 5, 5, 20),
    (20, 5, 6, 10),
    (11, 5, 7, 5);

INSERT INTO
    inscriptions (joueur_id, tournoi_id)
VALUES
    (4, 6),
    (8, 6),
    (13, 6),
    (16, 6),
    (20, 6),
    (1, 7),
    (2, 7),
    (6, 7),
    (10, 7),
    (14, 7),
    (3, 8),
    (7, 8),
    (11, 8),
    (18, 8);