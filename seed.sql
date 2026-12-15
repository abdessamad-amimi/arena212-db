INSERT INTO
    jeux (titre, genre, plateforme)
VALUES
    ('Valorant', 'FPS', 'PC'),
    ('Counter-Strike 2', 'FPS', 'PC'),
    ('EA Sports FC 26', 'Sport', 'Console'),
    ('Street Fighter 6', 'Combat', 'Console'),
    ('Fortnite', 'Battle Royale', 'PC'),
    ('PUBG Mobile', 'Battle Royale', 'Mobile'),
    ('Mario Kart 8', 'Course', 'Console'),
    ('League of Legends', 'MOBA', 'PC');

INSERT INTO
    joueurs (
        pseudo,
        nomComplet,
        email,
        ville,
        dateNaissance,
        dateInscription
    )
VALUES
    (
        'king_ali',
        'Ali Bennani',
        'ali.bennani@mail.ma',
        'Casablanca',
        '2002-03-14',
        '2026-09-01'
    ),
    (
        'sara_fps',
        'Sara El Amrani',
        'sara.elamrani@mail.ma',
        'Casablanca',
        '2001-07-22',
        '2026-09-03'
    ),
    (
        'ghost_yass',
        'Yassine Idrissi',
        'yassine.idrissi@mail.ma',
        'Casablanca',
        '2003-11-05',
        '2026-09-10'
    ),
    (
        'nour_gamer',
        'Nour Tazi',
        'nour.tazi@mail.ma',
        'Casablanca',
        NULL,
        '2026-09-15'
    ),
    (
        'dark_king',
        'Omar Alaoui',
        'omar.alaoui@mail.ma',
        'Casablanca',
        '2000-01-30',
        '2026-09-20'
    ),
    (
        'rabat_ninja',
        'Hamza Berrada',
        'hamza.berrada@mail.ma',
        'Rabat',
        '2002-05-18',
        '2026-09-05'
    ),
    (
        'lina_pro',
        'Lina Chraibi',
        'lina.chraibi@mail.ma',
        'Rabat',
        '2004-02-09',
        '2026-09-12'
    ),
    (
        'zak_attack',
        'Zakaria Fassi',
        'zakaria.fassi@mail.ma',
        'Rabat',
        '2001-12-25',
        '2026-09-25'
    ),
    (
        'imane_xo',
        'Imane Lahlou',
        'imane.lahlou@mail.ma',
        'Rabat',
        NULL,
        '2026-10-02'
    ),
    (
        'tanja_wolf',
        'Mehdi Benkirane',
        'mehdi.benkirane@mail.ma',
        'Tanger',
        '2002-08-11',
        '2026-09-07'
    ),
    (
        'yousra_x',
        'Yousra Meziane',
        'yousra.meziane@mail.ma',
        'Tanger',
        '2003-04-03',
        '2026-09-18'
    ),
    (
        'strait_sniper',
        'Anas Ouazzani',
        'anas.ouazzani@mail.ma',
        'Tanger',
        '2000-10-21',
        '2026-10-05'
    ),
    (
        'amine_tng',
        'Amine Zouaki',
        'amine.zouaki@mail.ma',
        'Tanger',
        '2004-06-14',
        '2026-10-10'
    ),
    (
        'red_city',
        'Soufiane Amrani',
        'soufiane.amrani@mail.ma',
        'Marrakech',
        '2001-09-09',
        '2026-09-08'
    ),
    (
        'kenza_rush',
        'Kenza Bouazza',
        'kenza.bouazza@mail.ma',
        'Marrakech',
        '2003-01-17',
        '2026-10-12'
    ),
    (
        'atlas_boss',
        'Reda Lamrani',
        'reda.lamrani@mail.ma',
        'Marrakech',
        NULL,
        '2026-10-20'
    ),
    (
        'souss_storm',
        'Ayoub Hajji',
        'ayoub.hajji@mail.ma',
        'Agadir',
        '2002-12-02',
        '2026-09-22'
    ),
    (
        'salma_ace',
        'Salma Ouali',
        'salma.ouali@mail.ma',
        'Agadir',
        '2001-03-27',
        '2026-10-25'
    ),
    (
        'wave_rider',
        'Ilyas Benali',
        'ilyas.benali@mail.ma',
        'Agadir',
        '2004-07-08',
        '2026-11-02'
    ),
    (
        'oujda_blaze',
        'Badr Cherkaoui',
        'badr.cherkaoui@mail.ma',
        'Oujda',
        '2002-02-20',
        '2026-11-10'
    ),
    (
        'ghofrane_gg',
        'Ghofrane Ziani',
        'ghofrane.ziani@mail.ma',
        'Oujda',
        '2003-09-13',
        '2026-11-18'
    ),
    (
        'silent_nabil',
        'Nabil Rachidi',
        'nabil.rachidi@mail.ma',
        'Oujda',
        '2000-05-06',
        '2026-11-25'
    );

INSERT INTO tournois (nom, idJeu, ville, dateTournoi, prizePool, statut) VALUES
    ('Casablanca Valorant Cup',   1, 'Casablanca', '2026-10-10', 15000, 'termine'),
    ('Rabat CS2 Open',            2, 'Rabat',      '2026-10-24',  8000, 'termine'),
    ('Tanger FC Showdown',        3, 'Tanger',     '2026-11-07',  5000, 'termine'),
    ('Marrakech Fight Night',     4, 'Marrakech',  '2026-11-21',  3000, 'termine'),
    ('Agadir Battle Royale',      5, 'Agadir',     '2026-12-05',  6000, 'termine'),
    ('Oujda Kart Cup',            7, 'Oujda',      '2026-12-14',  2000, 'encours'),
    ('Casablanca Winter MOBA',    8, 'Casablanca', '2026-12-20', 20000, 'avenir'), 
    ('Rabat Mobile Clash',        6, 'Rabat',      '2026-12-27',  4000, 'avenir'), 
    ('Tanger New Year Cup',       1, 'Tanger',     '2026-12-30', 10000, 'avenir'); 