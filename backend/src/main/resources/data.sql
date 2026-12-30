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

-- Stock des ingrédients (nom unique : IGNORE évite les doublons au redémarrage)
INSERT IGNORE INTO ingredient (nom, unite, quantite_stock, seuil_alerte) VALUES
('Semoule', 'kg', 40, 5),
('Farine', 'kg', 40, 6),
('Pâtes', 'kg', 15, 3),
('Riz', 'kg', 15, 3),
('Pois chiches', 'kg', 10, 2),
('Agneau', 'kg', 25, 4),
('Poulet', 'kg', 25, 4),
('Viande de boeuf', 'kg', 20, 3),
('Merguez', 'kg', 8, 1.5),
('Poisson', 'kg', 20, 3),
('Poulpe', 'kg', 12, 2),
('Crevettes', 'kg', 8, 2),
('Calamars', 'kg', 8, 1.5),
('Moules', 'kg', 6, 1),
('Thon', 'kg', 6, 1),
('Pommes de terre', 'kg', 30, 5),
('Tomates', 'kg', 30, 5),
('Poivrons', 'kg', 15, 3),
('Piments', 'kg', 6, 1),
('Oignons', 'kg', 20, 3),
('Ail', 'kg', 5, 1),
('Carottes', 'kg', 10, 2),
('Concombres', 'kg', 10, 2),
('Laitue', 'kg', 8, 1.5),
('Légumes de saison', 'kg', 30, 5),
('Olives', 'kg', 10, 2),
('Harissa', 'kg', 8, 1.5),
('Épices', 'kg', 5, 1),
('Poudre de mloukhia', 'kg', 5, 1),
('Fromage', 'kg', 10, 2),
('Beurre', 'kg', 8, 1.5),
('Sucre', 'kg', 30, 5),
('Miel', 'kg', 8, 1.5),
('Chocolat', 'kg', 5, 1),
('Dattes', 'kg', 15, 3),
('Amandes', 'kg', 10, 2),
('Pignons de pin', 'kg', 3, 0.5),
('Zgougou', 'kg', 4, 0.8),
('Citrons', 'kg', 15, 3),
('Oranges', 'kg', 25, 4),
('Fraises', 'kg', 8, 1.5),
('Bananes', 'kg', 10, 2),
('Pommes', 'kg', 10, 2),
('Menthe', 'kg', 3, 0.5),
('Thé', 'kg', 3, 0.5),
('Café', 'kg', 5, 1),
('Huile d''olive', 'L', 30, 5),
('Huile de friture', 'L', 50, 8),
('Lait', 'L', 20, 4),
('Eau de fleur d''oranger', 'L', 3, 0.5),
('Oeufs', 'pièce', 300, 40),
('Feuilles de brick', 'pièce', 400, 60),
('Pain', 'pièce', 100, 20),
('Eau minérale', 'bouteille', 150, 30),
('Eau gazeuse', 'bouteille', 80, 20),
('Boga', 'bouteille', 120, 24),
('Apla', 'bouteille', 120, 24),
('Coca-Cola', 'bouteille', 120, 24),
('Fanta', 'bouteille', 80, 20),
('Sprite', 'bouteille', 80, 20);

-- Recettes : quantité d'ingrédient pour 1 plat (NOT EXISTS évite les doublons)
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Salade méchouia' AND i.nom = 'Poivrons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Salade méchouia' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Salade méchouia' AND i.nom = 'Ail'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Salade méchouia' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Salade tunisienne' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Salade tunisienne' AND i.nom = 'Concombres'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Salade tunisienne' AND i.nom = 'Poivrons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Salade tunisienne' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Salade tunisienne' AND i.nom = 'Olives'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Salade tunisienne' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Omek Houria' AND i.nom = 'Carottes'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Omek Houria' AND i.nom = 'Ail'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Omek Houria' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Omek Houria' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Slata blankit' AND i.nom = 'Pommes de terre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Slata blankit' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Slata blankit' AND i.nom = 'Olives'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Slata blankit' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Salade de poulpe' AND i.nom = 'Poulpe'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Salade de poulpe' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Salade de poulpe' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Salade de poulpe' AND i.nom = 'Citrons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Salade de poulpe' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Salade de pommes de terre' AND i.nom = 'Pommes de terre'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Salade de pommes de terre' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Salade de pommes de terre' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Brik à l''œuf' AND i.nom = 'Feuilles de brick'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Brik à l''œuf' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Brik à l''œuf' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Brik au thon' AND i.nom = 'Feuilles de brick'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Brik au thon' AND i.nom = 'Thon'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Brik au thon' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Brik au thon' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Brik aux crevettes' AND i.nom = 'Feuilles de brick'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .07 FROM plat p, ingredient i WHERE p.nom = 'Brik aux crevettes' AND i.nom = 'Crevettes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Brik aux crevettes' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Brik aux crevettes' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 3 FROM plat p, ingredient i WHERE p.nom = 'Doigts de Fatma' AND i.nom = 'Feuilles de brick'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Doigts de Fatma' AND i.nom = 'Agneau'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Doigts de Fatma' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Fricassé tunisien' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Fricassé tunisien' AND i.nom = 'Thon'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Fricassé tunisien' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Fricassé tunisien' AND i.nom = 'Pommes de terre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Fricassé tunisien' AND i.nom = 'Harissa'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Fricassé tunisien' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Couscous à l''agneau' AND i.nom = 'Semoule'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Couscous à l''agneau' AND i.nom = 'Agneau'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Couscous à l''agneau' AND i.nom = 'Pois chiches'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Couscous à l''agneau' AND i.nom = 'Légumes de saison'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Couscous à l''agneau' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Couscous à l''agneau' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poulet' AND i.nom = 'Semoule'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .3 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poulet' AND i.nom = 'Poulet'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poulet' AND i.nom = 'Pois chiches'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poulet' AND i.nom = 'Légumes de saison'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poulet' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poulet' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poisson' AND i.nom = 'Semoule'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .3 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poisson' AND i.nom = 'Poisson'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poisson' AND i.nom = 'Légumes de saison'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poisson' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Couscous au poisson' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Couscous aux légumes' AND i.nom = 'Semoule'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Couscous aux légumes' AND i.nom = 'Pois chiches'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .35 FROM plat p, ingredient i WHERE p.nom = 'Couscous aux légumes' AND i.nom = 'Légumes de saison'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Couscous aux légumes' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Couscous aux légumes' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Rouz Jerbi' AND i.nom = 'Riz'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Rouz Jerbi' AND i.nom = 'Agneau'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Rouz Jerbi' AND i.nom = 'Légumes de saison'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Rouz Jerbi' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Rouz Jerbi' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Mloukhiya' AND i.nom = 'Poudre de mloukhia'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Mloukhiya' AND i.nom = 'Viande de boeuf'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Mloukhiya' AND i.nom = 'Ail'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Mloukhiya' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Kamounia' AND i.nom = 'Viande de boeuf'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Kamounia' AND i.nom = 'Épices'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Kamounia' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Kamounia' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .3 FROM plat p, ingredient i WHERE p.nom = 'Mosli poulet' AND i.nom = 'Poulet'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Mosli poulet' AND i.nom = 'Pommes de terre'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Mosli poulet' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Mosli poulet' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Mosli agneau' AND i.nom = 'Agneau'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Mosli agneau' AND i.nom = 'Pommes de terre'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Mosli agneau' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Mosli agneau' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Marqa jelbana' AND i.nom = 'Agneau'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Marqa jelbana' AND i.nom = 'Légumes de saison'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Marqa jelbana' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Marqa jelbana' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 3 FROM plat p, ingredient i WHERE p.nom = 'Tajine tunisien' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Tajine tunisien' AND i.nom = 'Poulet'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Tajine tunisien' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Tajine tunisien' AND i.nom = 'Pommes de terre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 2 FROM plat p, ingredient i WHERE p.nom = 'Chakchouka' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Chakchouka' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Chakchouka' AND i.nom = 'Poivrons'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Chakchouka' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Chakchouka' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Ojja merguez' AND i.nom = 'Merguez'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 2 FROM plat p, ingredient i WHERE p.nom = 'Ojja merguez' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Ojja merguez' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .015 FROM plat p, ingredient i WHERE p.nom = 'Ojja merguez' AND i.nom = 'Harissa'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Ojja merguez' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux crevettes' AND i.nom = 'Crevettes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 2 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux crevettes' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux crevettes' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .015 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux crevettes' AND i.nom = 'Harissa'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux crevettes' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux fruits de mer' AND i.nom = 'Crevettes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux fruits de mer' AND i.nom = 'Calamars'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux fruits de mer' AND i.nom = 'Moules'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 2 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux fruits de mer' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux fruits de mer' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .015 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux fruits de mer' AND i.nom = 'Harissa'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Ojja aux fruits de mer' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Kafteji' AND i.nom = 'Poivrons'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Kafteji' AND i.nom = 'Pommes de terre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Kafteji' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 2 FROM plat p, ingredient i WHERE p.nom = 'Kafteji' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Kafteji' AND i.nom = 'Huile de friture'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Lablabi' AND i.nom = 'Pois chiches'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Lablabi' AND i.nom = 'Pain'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Lablabi' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .015 FROM plat p, ingredient i WHERE p.nom = 'Lablabi' AND i.nom = 'Harissa'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Lablabi' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Nwasser au poulet' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Nwasser au poulet' AND i.nom = 'Poulet'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Nwasser au poulet' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Nwasser au poulet' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Nwasser à l''agneau' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Nwasser à l''agneau' AND i.nom = 'Agneau'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Nwasser à l''agneau' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Nwasser à l''agneau' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Makarouna au poulet' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Makarouna au poulet' AND i.nom = 'Poulet'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Makarouna au poulet' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Makarouna au poulet' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Makarouna au poulet' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Makarouna à la viande' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Makarouna à la viande' AND i.nom = 'Viande de boeuf'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Makarouna à la viande' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Makarouna à la viande' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Makarouna à la viande' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti à la viande' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti à la viande' AND i.nom = 'Viande de boeuf'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti à la viande' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti à la viande' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti aux fruits de mer' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti aux fruits de mer' AND i.nom = 'Crevettes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti aux fruits de mer' AND i.nom = 'Calamars'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti aux fruits de mer' AND i.nom = 'Moules'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti aux fruits de mer' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti aux fruits de mer' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti au poulet' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti au poulet' AND i.nom = 'Poulet'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti au poulet' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Spaghetti au poulet' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Pâtes aux crevettes' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Pâtes aux crevettes' AND i.nom = 'Crevettes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Pâtes aux crevettes' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Pâtes aux crevettes' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Pâtes à la sauce tomate' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Pâtes à la sauce tomate' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Pâtes à la sauce tomate' AND i.nom = 'Ail'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Pâtes à la sauce tomate' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Lasagnes à la tunisienne' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Lasagnes à la tunisienne' AND i.nom = 'Viande de boeuf'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Lasagnes à la tunisienne' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Lasagnes à la tunisienne' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Escalope de poulet grillée' AND i.nom = 'Poulet'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Escalope de poulet grillée' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Brochettes de poulet' AND i.nom = 'Poulet'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Brochettes de poulet' AND i.nom = 'Poivrons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Brochettes de poulet' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Brochettes d''agneau' AND i.nom = 'Agneau'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Brochettes d''agneau' AND i.nom = 'Poivrons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Brochettes d''agneau' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .3 FROM plat p, ingredient i WHERE p.nom = 'Côtelettes d''agneau' AND i.nom = 'Agneau'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Côtelettes d''agneau' AND i.nom = 'Épices'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Merguez grillées' AND i.nom = 'Merguez'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .3 FROM plat p, ingredient i WHERE p.nom = 'Viande grillée' AND i.nom = 'Viande de boeuf'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Viande grillée' AND i.nom = 'Épices'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Mixte de grillades' AND i.nom = 'Agneau'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Mixte de grillades' AND i.nom = 'Poulet'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Mixte de grillades' AND i.nom = 'Merguez'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .4 FROM plat p, ingredient i WHERE p.nom = 'Poulet grillé' AND i.nom = 'Poulet'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Poulet grillé' AND i.nom = 'Épices'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Chich taouk' AND i.nom = 'Poulet'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Chich taouk' AND i.nom = 'Ail'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Chich taouk' AND i.nom = 'Citrons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Chich taouk' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .35 FROM plat p, ingredient i WHERE p.nom = 'Poisson grillé' AND i.nom = 'Poisson'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Poisson grillé' AND i.nom = 'Citrons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Poisson grillé' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .35 FROM plat p, ingredient i WHERE p.nom = 'Poisson frit' AND i.nom = 'Poisson'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Poisson frit' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Poisson frit' AND i.nom = 'Huile de friture'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .35 FROM plat p, ingredient i WHERE p.nom = 'Poisson au four' AND i.nom = 'Poisson'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Poisson au four' AND i.nom = 'Pommes de terre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Poisson au four' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Poisson au four' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .3 FROM plat p, ingredient i WHERE p.nom = 'Poisson en sauce piquante' AND i.nom = 'Poisson'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Poisson en sauce piquante' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Poisson en sauce piquante' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Poisson en sauce piquante' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Calamars farcis' AND i.nom = 'Calamars'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Calamars farcis' AND i.nom = 'Riz'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Calamars farcis' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Crevettes sautées' AND i.nom = 'Crevettes'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Crevettes sautées' AND i.nom = 'Ail'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Crevettes sautées' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Riz aux fruits de mer' AND i.nom = 'Riz'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Riz aux fruits de mer' AND i.nom = 'Crevettes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Riz aux fruits de mer' AND i.nom = 'Calamars'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Riz aux fruits de mer' AND i.nom = 'Moules'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Pâtes aux fruits de mer' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Pâtes aux fruits de mer' AND i.nom = 'Crevettes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Pâtes aux fruits de mer' AND i.nom = 'Calamars'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Pâtes aux fruits de mer' AND i.nom = 'Moules'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .3 FROM plat p, ingredient i WHERE p.nom = 'Moules en sauce' AND i.nom = 'Moules'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Moules en sauce' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Moules en sauce' AND i.nom = 'Ail'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Fruits de mer grillés' AND i.nom = 'Crevettes'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Fruits de mer grillés' AND i.nom = 'Calamars'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Fruits de mer grillés' AND i.nom = 'Poulpe'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Fruits de mer grillés' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sandwich tunisien' AND i.nom = 'Pain'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Sandwich tunisien' AND i.nom = 'Thon'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sandwich tunisien' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Sandwich tunisien' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Sandwich tunisien' AND i.nom = 'Olives'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sandwich escalope' AND i.nom = 'Pain'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Sandwich escalope' AND i.nom = 'Poulet'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Sandwich escalope' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sandwich kafteji' AND i.nom = 'Pain'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Sandwich kafteji' AND i.nom = 'Poivrons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Sandwich kafteji' AND i.nom = 'Pommes de terre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sandwich kafteji' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Sandwich kafteji' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Chapati tunisien' AND i.nom = 'Farine'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Chapati tunisien' AND i.nom = 'Thon'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Chapati tunisien' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Chapati tunisien' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Mlewi farci' AND i.nom = 'Semoule'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Mlewi farci' AND i.nom = 'Thon'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Mlewi farci' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Mlewi farci' AND i.nom = 'Harissa'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Makloub' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Makloub' AND i.nom = 'Poulet'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Makloub' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Fricassé' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Fricassé' AND i.nom = 'Thon'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Fricassé' AND i.nom = 'Pommes de terre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Fricassé' AND i.nom = 'Harissa'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Fricassé' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sandwich thon' AND i.nom = 'Pain'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Sandwich thon' AND i.nom = 'Thon'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Sandwich thon' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sandwich chawarma' AND i.nom = 'Pain'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Sandwich chawarma' AND i.nom = 'Poulet'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Sandwich chawarma' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sandwich kebab' AND i.nom = 'Pain'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Sandwich kebab' AND i.nom = 'Viande de boeuf'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Sandwich kebab' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Sandwich kebab' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sandwich merguez' AND i.nom = 'Pain'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Sandwich merguez' AND i.nom = 'Merguez'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sandwich baguette farcie' AND i.nom = 'Pain'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Sandwich baguette farcie' AND i.nom = 'Poulet'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Sandwich baguette farcie' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Sandwich baguette farcie' AND i.nom = 'Laitue'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Pizza tunisienne' AND i.nom = 'Farine'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Pizza tunisienne' AND i.nom = 'Thon'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Pizza tunisienne' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Pizza tunisienne' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Pizza tunisienne' AND i.nom = 'Olives'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Pizza margherita' AND i.nom = 'Farine'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Pizza margherita' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Pizza margherita' AND i.nom = 'Tomates'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Pizza quatre fromages' AND i.nom = 'Farine'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Pizza quatre fromages' AND i.nom = 'Fromage'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Pizza escalope' AND i.nom = 'Farine'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Pizza escalope' AND i.nom = 'Poulet'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Pizza escalope' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Pizza escalope' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Pizza thon' AND i.nom = 'Farine'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Pizza thon' AND i.nom = 'Thon'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Pizza thon' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Pizza thon' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Chorba au poulet' AND i.nom = 'Poulet'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Chorba au poulet' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Chorba au poulet' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Chorba aux boulettes' AND i.nom = 'Viande de boeuf'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Chorba aux boulettes' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Chorba aux boulettes' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Soupe de légumes' AND i.nom = 'Légumes de saison'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Soupe de légumes' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Soupe de poisson' AND i.nom = 'Poisson'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Soupe de poisson' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Soupe de poisson' AND i.nom = 'Pâtes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Makroudh' AND i.nom = 'Semoule'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Makroudh' AND i.nom = 'Dattes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Makroudh' AND i.nom = 'Miel'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Makroudh' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 3 FROM plat p, ingredient i WHERE p.nom = 'Baklawa tunisienne' AND i.nom = 'Feuilles de brick'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Baklawa tunisienne' AND i.nom = 'Amandes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Baklawa tunisienne' AND i.nom = 'Miel'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Baklawa tunisienne' AND i.nom = 'Beurre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Kaak warka' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Kaak warka' AND i.nom = 'Amandes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Kaak warka' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Kaak warka' AND i.nom = 'Eau de fleur d''oranger'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Ghraiba homs' AND i.nom = 'Pois chiches'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Ghraiba homs' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Ghraiba homs' AND i.nom = 'Beurre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Ghraiba droô' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Ghraiba droô' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Ghraiba droô' AND i.nom = 'Beurre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 2 FROM plat p, ingredient i WHERE p.nom = 'Samsa' AND i.nom = 'Feuilles de brick'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Samsa' AND i.nom = 'Amandes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Samsa' AND i.nom = 'Miel'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Samsa' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Yoyo tunisien' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Yoyo tunisien' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Yoyo tunisien' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Yoyo tunisien' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Bambalouni' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Bambalouni' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Bambalouni' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Zlabia' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Zlabia' AND i.nom = 'Miel'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Zlabia' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Mlabes' AND i.nom = 'Amandes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Mlabes' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Assida zgougou' AND i.nom = 'Zgougou'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Assida zgougou' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Assida zgougou' AND i.nom = 'Amandes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Assida bidha' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Assida bidha' AND i.nom = 'Miel'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Assida bidha' AND i.nom = 'Beurre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Bouza' AND i.nom = 'Lait'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Bouza' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Bouza' AND i.nom = 'Amandes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Crème dessert' AND i.nom = 'Lait'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Crème dessert' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Crème dessert' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Salade de fruits' AND i.nom = 'Oranges'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Salade de fruits' AND i.nom = 'Pommes'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Salade de fruits' AND i.nom = 'Bananes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Salade de fruits' AND i.nom = 'Fraises'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Tiramisu' AND i.nom = 'Fromage'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Tiramisu' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Tiramisu' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Tiramisu' AND i.nom = 'Café'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Fondant au chocolat' AND i.nom = 'Chocolat'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Fondant au chocolat' AND i.nom = 'Beurre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 2 FROM plat p, ingredient i WHERE p.nom = 'Fondant au chocolat' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Fondant au chocolat' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Fondant au chocolat' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .06 FROM plat p, ingredient i WHERE p.nom = 'Crêpe au chocolat' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Crêpe au chocolat' AND i.nom = 'Lait'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Crêpe au chocolat' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Crêpe au chocolat' AND i.nom = 'Chocolat'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Gaufre' AND i.nom = 'Farine'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Gaufre' AND i.nom = 'Lait'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Gaufre' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Gaufre' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Glace' AND i.nom = 'Lait'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Glace' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Eau minérale' AND i.nom = 'Eau minérale'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Eau gazeuse' AND i.nom = 'Eau gazeuse'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Boga' AND i.nom = 'Boga'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Apla' AND i.nom = 'Apla'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Coca-Cola' AND i.nom = 'Coca-Cola'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Fanta' AND i.nom = 'Fanta'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sprite' AND i.nom = 'Sprite'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .4 FROM plat p, ingredient i WHERE p.nom = 'Jus d''orange' AND i.nom = 'Oranges'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Jus de citron' AND i.nom = 'Citrons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Jus de citron' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Citronnade tunisienne' AND i.nom = 'Citrons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Citronnade tunisienne' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Citronnade tunisienne' AND i.nom = 'Menthe'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Jus de fraise' AND i.nom = 'Fraises'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Jus de fraise' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .2 FROM plat p, ingredient i WHERE p.nom = 'Jus de banane' AND i.nom = 'Bananes'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Jus de banane' AND i.nom = 'Lait'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Jus de banane' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .35 FROM plat p, ingredient i WHERE p.nom = 'Jus de pomme' AND i.nom = 'Pommes'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .15 FROM plat p, ingredient i WHERE p.nom = 'Cocktail de fruits' AND i.nom = 'Oranges'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Cocktail de fruits' AND i.nom = 'Pommes'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Cocktail de fruits' AND i.nom = 'Bananes'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Cocktail de fruits' AND i.nom = 'Fraises'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Thé à la menthe' AND i.nom = 'Thé'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Thé à la menthe' AND i.nom = 'Menthe'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Thé à la menthe' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Thé aux pignons' AND i.nom = 'Thé'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Thé aux pignons' AND i.nom = 'Menthe'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Thé aux pignons' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Thé aux pignons' AND i.nom = 'Pignons de pin'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .008 FROM plat p, ingredient i WHERE p.nom = 'Café express' AND i.nom = 'Café'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .008 FROM plat p, ingredient i WHERE p.nom = 'Café express' AND i.nom = 'Sucre'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .012 FROM plat p, ingredient i WHERE p.nom = 'Café turc' AND i.nom = 'Café'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Café turc' AND i.nom = 'Sucre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Cappuccino' AND i.nom = 'Café'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .12 FROM plat p, ingredient i WHERE p.nom = 'Cappuccino' AND i.nom = 'Lait'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .008 FROM plat p, ingredient i WHERE p.nom = 'Cappuccino' AND i.nom = 'Sucre'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Frites' AND i.nom = 'Pommes de terre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Frites' AND i.nom = 'Huile de friture'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Riz blanc' AND i.nom = 'Riz'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Riz blanc' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Riz aux légumes' AND i.nom = 'Riz'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Riz aux légumes' AND i.nom = 'Légumes de saison'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Riz aux légumes' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Légumes grillés' AND i.nom = 'Légumes de saison'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Légumes grillés' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .1 FROM plat p, ingredient i WHERE p.nom = 'Salade verte' AND i.nom = 'Laitue'
                                                  AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Salade verte' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Salade composée' AND i.nom = 'Laitue'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .08 FROM plat p, ingredient i WHERE p.nom = 'Salade composée' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Salade composée' AND i.nom = 'Concombres'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Salade composée' AND i.nom = 'Olives'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Purée de pommes de terre' AND i.nom = 'Pommes de terre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Purée de pommes de terre' AND i.nom = 'Lait'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Purée de pommes de terre' AND i.nom = 'Beurre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .25 FROM plat p, ingredient i WHERE p.nom = 'Pommes de terre sautées' AND i.nom = 'Pommes de terre'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Pommes de terre sautées' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Pain tunisien' AND i.nom = 'Pain'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Harissa' AND i.nom = 'Harissa'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Harissa' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sauce mayonnaise' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .05 FROM plat p, ingredient i WHERE p.nom = 'Sauce mayonnaise' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Sauce mayonnaise' AND i.nom = 'Citrons'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, 1 FROM plat p, ingredient i WHERE p.nom = 'Sauce algérienne' AND i.nom = 'Oeufs'
                                                 AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .04 FROM plat p, ingredient i WHERE p.nom = 'Sauce algérienne' AND i.nom = 'Huile de friture'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .005 FROM plat p, ingredient i WHERE p.nom = 'Sauce algérienne' AND i.nom = 'Harissa'
                                                    AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Sauce algérienne' AND i.nom = 'Oignons'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .02 FROM plat p, ingredient i WHERE p.nom = 'Sauce piquante' AND i.nom = 'Piments'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .03 FROM plat p, ingredient i WHERE p.nom = 'Sauce piquante' AND i.nom = 'Tomates'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);
INSERT INTO plat_ingredient (plat_id, ingredient_id, quantite_necessaire)
SELECT p.id, i.id, .01 FROM plat p, ingredient i WHERE p.nom = 'Sauce piquante' AND i.nom = 'Huile d''olive'
                                                   AND NOT EXISTS (SELECT 1 FROM plat_ingredient x WHERE x.plat_id = p.id AND x.ingredient_id = i.id);