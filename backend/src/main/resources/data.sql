SET NAMES utf8mb4;

INSERT INTO categorie (nom) SELECT 'Entrées' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categorie WHERE nom = 'Entrées');
INSERT INTO categorie (nom) SELECT 'Plats principaux' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categorie WHERE nom = 'Plats principaux');
INSERT INTO categorie (nom) SELECT 'Pâtes' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categorie WHERE nom = 'Pâtes');
INSERT INTO categorie (nom) SELECT 'Grillades' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categorie WHERE nom = 'Grillades');
INSERT INTO categorie (nom) SELECT 'Poissons et fruits de mer' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categorie WHERE nom = 'Poissons et fruits de mer');
INSERT INTO categorie (nom) SELECT 'Sandwichs et fast-food' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categorie WHERE nom = 'Sandwichs et fast-food');
INSERT INTO categorie (nom) SELECT 'Soupes' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categorie WHERE nom = 'Soupes');
INSERT INTO categorie (nom) SELECT 'Desserts et pâtisseries' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categorie WHERE nom = 'Desserts et pâtisseries');
INSERT INTO categorie (nom) SELECT 'Boissons' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categorie WHERE nom = 'Boissons');
INSERT INTO categorie (nom) SELECT 'Accompagnements' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categorie WHERE nom = 'Accompagnements');

-- Entrées (prix provisoire : 6 DT)
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Salade méchouia', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Salade méchouia');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Salade tunisienne', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Salade tunisienne');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Omek Houria', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Omek Houria');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Slata blankit', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Slata blankit');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Salade de poulpe', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Salade de poulpe');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Salade de pommes de terre', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Salade de pommes de terre');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Brik à l''œuf', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Brik à l''œuf');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Brik au thon', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Brik au thon');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Brik aux crevettes', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Brik aux crevettes');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Doigts de Fatma', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Doigts de Fatma');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Fricassé tunisien', '', 6.000, 1, MIN(id) FROM categorie WHERE nom = 'Entrées'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Fricassé tunisien');

-- Plats principaux (prix provisoire : 18 DT)
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Couscous à l''agneau', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Couscous à l''agneau');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Couscous au poulet', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Couscous au poulet');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Couscous au poisson', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Couscous au poisson');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Couscous aux légumes', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Couscous aux légumes');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Rouz Jerbi', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Rouz Jerbi');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Mloukhiya', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Mloukhiya');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Kamounia', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Kamounia');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Mosli poulet', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Mosli poulet');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Mosli agneau', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Mosli agneau');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Marqa jelbana', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Marqa jelbana');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Tajine tunisien', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Tajine tunisien');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Chakchouka', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Chakchouka');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Ojja merguez', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Ojja merguez');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Ojja aux crevettes', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Ojja aux crevettes');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Ojja aux fruits de mer', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Ojja aux fruits de mer');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Kafteji', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Kafteji');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Lablabi', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Lablabi');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Nwasser au poulet', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Nwasser au poulet');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Nwasser à l''agneau', '', 18.000, 1, MIN(id) FROM categorie WHERE nom = 'Plats principaux'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Nwasser à l''agneau');

-- Pâtes (prix provisoire : 15 DT)
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Makarouna au poulet', '', 15.000, 1, MIN(id) FROM categorie WHERE nom = 'Pâtes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Makarouna au poulet');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Makarouna à la viande', '', 15.000, 1, MIN(id) FROM categorie WHERE nom = 'Pâtes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Makarouna à la viande');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Spaghetti à la viande', '', 15.000, 1, MIN(id) FROM categorie WHERE nom = 'Pâtes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Spaghetti à la viande');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Spaghetti aux fruits de mer', '', 15.000, 1, MIN(id) FROM categorie WHERE nom = 'Pâtes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Spaghetti aux fruits de mer');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Spaghetti au poulet', '', 15.000, 1, MIN(id) FROM categorie WHERE nom = 'Pâtes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Spaghetti au poulet');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Pâtes aux crevettes', '', 15.000, 1, MIN(id) FROM categorie WHERE nom = 'Pâtes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Pâtes aux crevettes');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Pâtes à la sauce tomate', '', 15.000, 1, MIN(id) FROM categorie WHERE nom = 'Pâtes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Pâtes à la sauce tomate');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Lasagnes à la tunisienne', '', 15.000, 1, MIN(id) FROM categorie WHERE nom = 'Pâtes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Lasagnes à la tunisienne');

-- Grillades (prix provisoire : 22 DT)
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Escalope de poulet grillée', '', 22.000, 1, MIN(id) FROM categorie WHERE nom = 'Grillades'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Escalope de poulet grillée');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Brochettes de poulet', '', 22.000, 1, MIN(id) FROM categorie WHERE nom = 'Grillades'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Brochettes de poulet');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Brochettes d''agneau', '', 22.000, 1, MIN(id) FROM categorie WHERE nom = 'Grillades'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Brochettes d''agneau');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Côtelettes d''agneau', '', 22.000, 1, MIN(id) FROM categorie WHERE nom = 'Grillades'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Côtelettes d''agneau');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Merguez grillées', '', 22.000, 1, MIN(id) FROM categorie WHERE nom = 'Grillades'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Merguez grillées');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Viande grillée', '', 22.000, 1, MIN(id) FROM categorie WHERE nom = 'Grillades'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Viande grillée');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Mixte de grillades', '', 22.000, 1, MIN(id) FROM categorie WHERE nom = 'Grillades'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Mixte de grillades');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Poulet grillé', '', 22.000, 1, MIN(id) FROM categorie WHERE nom = 'Grillades'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Poulet grillé');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Chich taouk', '', 22.000, 1, MIN(id) FROM categorie WHERE nom = 'Grillades'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Chich taouk');

-- Poissons et fruits de mer (prix provisoire : 25 DT)
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Poisson grillé', '', 25.000, 1, MIN(id) FROM categorie WHERE nom = 'Poissons et fruits de mer'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Poisson grillé');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Poisson frit', '', 25.000, 1, MIN(id) FROM categorie WHERE nom = 'Poissons et fruits de mer'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Poisson frit');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Poisson au four', '', 25.000, 1, MIN(id) FROM categorie WHERE nom = 'Poissons et fruits de mer'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Poisson au four');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Poisson en sauce piquante', '', 25.000, 1, MIN(id) FROM categorie WHERE nom = 'Poissons et fruits de mer'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Poisson en sauce piquante');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Calamars farcis', '', 25.000, 1, MIN(id) FROM categorie WHERE nom = 'Poissons et fruits de mer'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Calamars farcis');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Crevettes sautées', '', 25.000, 1, MIN(id) FROM categorie WHERE nom = 'Poissons et fruits de mer'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Crevettes sautées');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Riz aux fruits de mer', '', 25.000, 1, MIN(id) FROM categorie WHERE nom = 'Poissons et fruits de mer'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Riz aux fruits de mer');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Pâtes aux fruits de mer', '', 25.000, 1, MIN(id) FROM categorie WHERE nom = 'Poissons et fruits de mer'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Pâtes aux fruits de mer');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Moules en sauce', '', 25.000, 1, MIN(id) FROM categorie WHERE nom = 'Poissons et fruits de mer'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Moules en sauce');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Fruits de mer grillés', '', 25.000, 1, MIN(id) FROM categorie WHERE nom = 'Poissons et fruits de mer'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Fruits de mer grillés');

-- Sandwichs et fast-food (prix provisoire : 9 DT)
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sandwich tunisien', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sandwich tunisien');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sandwich escalope', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sandwich escalope');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sandwich kafteji', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sandwich kafteji');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Chapati tunisien', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Chapati tunisien');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Mlewi farci', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Mlewi farci');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Makloub', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Makloub');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Fricassé', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Fricassé');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sandwich thon', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sandwich thon');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sandwich chawarma', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sandwich chawarma');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sandwich kebab', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sandwich kebab');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sandwich merguez', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sandwich merguez');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sandwich baguette farcie', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sandwich baguette farcie');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Pizza tunisienne', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Pizza tunisienne');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Pizza margherita', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Pizza margherita');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Pizza quatre fromages', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Pizza quatre fromages');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Pizza escalope', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Pizza escalope');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Pizza thon', '', 9.000, 1, MIN(id) FROM categorie WHERE nom = 'Sandwichs et fast-food'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Pizza thon');

-- Soupes (prix provisoire : 7 DT)
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Chorba au poulet', '', 7.000, 1, MIN(id) FROM categorie WHERE nom = 'Soupes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Chorba au poulet');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Chorba aux boulettes', '', 7.000, 1, MIN(id) FROM categorie WHERE nom = 'Soupes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Chorba aux boulettes');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Soupe de légumes', '', 7.000, 1, MIN(id) FROM categorie WHERE nom = 'Soupes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Soupe de légumes');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Soupe de poisson', '', 7.000, 1, MIN(id) FROM categorie WHERE nom = 'Soupes'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Soupe de poisson');

-- Desserts et pâtisseries (prix provisoire : 5 DT)
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Makroudh', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Makroudh');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Baklawa tunisienne', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Baklawa tunisienne');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Kaak warka', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Kaak warka');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Ghraiba homs', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Ghraiba homs');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Ghraiba droô', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Ghraiba droô');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Samsa', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Samsa');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Yoyo tunisien', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Yoyo tunisien');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Bambalouni', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Bambalouni');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Zlabia', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Zlabia');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Mlabes', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Mlabes');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Assida zgougou', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Assida zgougou');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Assida bidha', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Assida bidha');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Bouza', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Bouza');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Crème dessert', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Crème dessert');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Salade de fruits', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Salade de fruits');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Tiramisu', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Tiramisu');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Fondant au chocolat', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Fondant au chocolat');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Crêpe au chocolat', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Crêpe au chocolat');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Gaufre', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Gaufre');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Glace', '', 5.000, 1, MIN(id) FROM categorie WHERE nom = 'Desserts et pâtisseries'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Glace');

-- Boissons (prix provisoire : 4 DT)
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Eau minérale', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Eau minérale');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Eau gazeuse', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Eau gazeuse');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Boga', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Boga');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Apla', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Apla');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Coca-Cola', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Coca-Cola');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Fanta', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Fanta');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sprite', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sprite');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Jus d''orange', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Jus d''orange');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Jus de citron', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Jus de citron');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Citronnade tunisienne', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Citronnade tunisienne');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Jus de fraise', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Jus de fraise');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Jus de banane', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Jus de banane');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Jus de pomme', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Jus de pomme');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Cocktail de fruits', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Cocktail de fruits');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Thé à la menthe', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Thé à la menthe');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Thé aux pignons', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Thé aux pignons');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Café express', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Café express');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Café turc', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Café turc');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Cappuccino', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Boissons'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Cappuccino');

-- Accompagnements (prix provisoire : 4 DT)
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Frites', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Frites');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Riz blanc', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Riz blanc');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Riz aux légumes', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Riz aux légumes');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Légumes grillés', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Légumes grillés');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Salade verte', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Salade verte');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Salade composée', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Salade composée');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Purée de pommes de terre', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Purée de pommes de terre');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Pommes de terre sautées', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Pommes de terre sautées');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Pain tunisien', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Pain tunisien');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Harissa', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Harissa');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sauce mayonnaise', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sauce mayonnaise');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sauce algérienne', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sauce algérienne');
INSERT INTO plat (nom, description, prix, disponible, categorie_id)
SELECT 'Sauce piquante', '', 4.000, 1, MIN(id) FROM categorie WHERE nom = 'Accompagnements'
HAVING NOT EXISTS (SELECT 1 FROM plat WHERE nom = 'Sauce piquante');
