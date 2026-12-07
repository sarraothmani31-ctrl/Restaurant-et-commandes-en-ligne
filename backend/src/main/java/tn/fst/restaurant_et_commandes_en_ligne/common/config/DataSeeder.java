package tn.fst.restaurant_et_commandes_en_ligne.common.config;

import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.Categorie;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.Plat;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.PlatIngredient;
import tn.fst.restaurant_et_commandes_en_ligne.carte.repository.CategorieRepository;
import tn.fst.restaurant_et_commandes_en_ligne.carte.repository.PlatRepository;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.entity.Livreur;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.repository.LivreurRepository;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.entity.TableRestaurant;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.repository.TableRestaurantRepository;
import tn.fst.restaurant_et_commandes_en_ligne.stock.entity.Ingredient;
import tn.fst.restaurant_et_commandes_en_ligne.stock.repository.IngredientRepository;

import java.util.HashMap;
import java.util.Map;

/**
 * Remplit la base au premier démarrage avec la carte du restaurant BNAYNA (carte.pdf),
 * les ingrédients (stock), les tables et quelques livreurs.
 * Ne fait rien si la base contient déjà des données.
 * Désactivable avec : app.seed.enabled=false
 *
 * ⚠ Les prix (en DT), les descriptions et les quantités des recettes sont des valeurs
 *   indicatives : à ajuster depuis l'espace "Gestion" du site.
 */
@Component
@RequiredArgsConstructor
@ConditionalOnProperty(name = "app.seed.enabled", havingValue = "true", matchIfMissing = true)
public class DataSeeder implements CommandLineRunner {

    private final CategorieRepository categorieRepo;
    private final PlatRepository platRepo;
    private final IngredientRepository ingredientRepo;
    private final TableRestaurantRepository tableRepo;
    private final LivreurRepository livreurRepo;

    private final Map<String, Ingredient> ingredients = new HashMap<>();

    @Override
    public void run(String... args) {
        if (categorieRepo.count() == 0 && ingredientRepo.count() == 0) {
            creerIngredients();
            creerCarte();
        }
        if (tableRepo.count() == 0) {
            creerTables();
        }
        if (livreurRepo.count() == 0) {
            creerLivreurs();
        }
    }

    // ------------------------------------------------------------------ stock
    private void creerIngredients() {
        // nom, unité, stock de départ, seuil d'alerte
        ing("Semoule", "kg", 40, 5);
        ing("Farine", "kg", 40, 6);
        ing("Agneau", "kg", 25, 4);
        ing("Poulet", "kg", 25, 4);
        ing("Poisson", "kg", 20, 3);
        ing("Poulpe", "kg", 12, 2);
        ing("Crevettes", "kg", 8, 2);
        ing("Thon", "kg", 6, 1);
        ing("Merguez", "kg", 8, 1.5);
        ing("Oeufs", "pièce", 300, 40);
        ing("Pommes de terre", "kg", 30, 5);
        ing("Tomates", "kg", 30, 5);
        ing("Poivrons", "kg", 15, 3);
        ing("Piments", "kg", 6, 1);
        ing("Oignons", "kg", 20, 3);
        ing("Concombres", "kg", 10, 2);
        ing("Carottes", "kg", 10, 2);
        ing("Betteraves", "kg", 8, 1.5);
        ing("Légumes de saison", "kg", 30, 5);
        ing("Pois chiches", "kg", 10, 2);
        ing("Pâtes", "kg", 15, 3);
        ing("Riz", "kg", 15, 3);
        ing("Huile d'olive", "L", 30, 5);
        ing("Huile de friture", "L", 50, 8);
        ing("Harissa", "kg", 8, 1.5);
        ing("Olives", "kg", 10, 2);
        ing("Ail", "kg", 5, 1);
        ing("Épices", "kg", 5, 1);
        ing("Poudre de mloukhia", "kg", 5, 1);
        ing("Feuilles de brick", "pièce", 400, 60);
        ing("Dattes", "kg", 15, 3);
        ing("Amandes", "kg", 10, 2);
        ing("Pignons de pin", "kg", 3, 0.5);
        ing("Zgougou", "kg", 4, 0.8);
        ing("Miel", "kg", 8, 1.5);
        ing("Sucre", "kg", 30, 5);
        ing("Beurre", "kg", 8, 1.5);
        ing("Eau de fleur d'oranger", "L", 3, 0.5);
        ing("Thé", "kg", 3, 0.5);
        ing("Menthe", "kg", 3, 0.5);
        ing("Café", "kg", 5, 1);
        ing("Citrons", "kg", 15, 3);
        ing("Grenades", "kg", 25, 4);
        ing("Oranges", "kg", 25, 4);
        ing("Figues de barbarie", "kg", 15, 3);
        ing("Boga Lime", "bouteille", 120, 24);
        ing("Boga Cidre", "bouteille", 120, 24);
        ing("Apla", "bouteille", 120, 24);
    }

    // ------------------------------------------------------------------ carte
    private void creerCarte() {
        Categorie entrees = categorie("Entrées et salades", "Pour bien commencer le repas");
        Categorie plats = categorie("Plats principaux", "Les grands classiques de la cuisine tunisienne");
        Categorie accomp = categorie("Accompagnements et pains", "Pains, harissa et petits plus");
        Categorie desserts = categorie("Desserts et douceurs", "Pâtisseries et crèmes traditionnelles");
        Categorie boissons = categorie("Boissons", "Thés, jus frais et sodas tunisiens");

        // plat(catégorie, nom, description, prix en DT, "Ingrédient:quantité pour 1 plat", ...)
        plat(entrees, "Salade méchouia", "Poivrons et tomates grillés, ail et huile d'olive.", 7.5,
                "Poivrons:0.15", "Tomates:0.1", "Huile d'olive:0.02", "Ail:0.005");
        plat(entrees, "Salade tunisienne", "Tomates, concombre, poivron, oignon et olives.", 6.0,
                "Tomates:0.12", "Concombres:0.08", "Poivrons:0.05", "Oignons:0.03", "Olives:0.03", "Huile d'olive:0.02");
        plat(entrees, "Omek Houria", "Purée de carottes relevée au cumin et à la harissa.", 6.5,
                "Carottes:0.2", "Ail:0.005", "Harissa:0.01", "Huile d'olive:0.02", "Épices:0.005");
        plat(entrees, "Slata Blankit", "Salade fraîche de la maison, assaisonnée à la tunisienne.", 6.5,
                "Tomates:0.1", "Oignons:0.03", "Huile d'olive:0.02");
        plat(entrees, "Fricassé tunisien", "Petit pain frit garni de thon, œuf, pommes de terre et harissa.", 3.5,
                "Farine:0.08", "Thon:0.04", "Oeufs:1", "Pommes de terre:0.05", "Olives:0.01", "Harissa:0.005", "Huile de friture:0.05");
        plat(entrees, "Brick au thon", "Feuille croustillante, thon, œuf et persil.", 5.5,
                "Feuilles de brick:1", "Thon:0.06", "Oeufs:1", "Huile de friture:0.05");
        plat(entrees, "Brick aux crevettes", "Feuille croustillante garnie de crevettes et d'œuf.", 9.5,
                "Feuilles de brick:1", "Crevettes:0.07", "Oeufs:1", "Huile de friture:0.05");
        plat(entrees, "Slata méchouia au poulpe", "Salade méchouia servie avec du poulpe tendre.", 14.0,
                "Poivrons:0.12", "Tomates:0.08", "Poulpe:0.1", "Huile d'olive:0.02");
        plat(entrees, "Salade de poulpe tunisienne", "Poulpe mariné au citron, pommes de terre et harissa.", 15.0,
                "Poulpe:0.15", "Pommes de terre:0.08", "Harissa:0.01", "Huile d'olive:0.02", "Citrons:0.03");
        plat(entrees, "Salade de betteraves à la tunisienne", "Betteraves, ail, citron et huile d'olive.", 6.5,
                "Betteraves:0.2", "Huile d'olive:0.02", "Ail:0.005", "Citrons:0.02");
        plat(entrees, "Doigts de Fatma", "Petits rouleaux dorés farcis à la viande.", 8.0,
                "Feuilles de brick:3", "Agneau:0.06", "Huile de friture:0.06");

        plat(plats, "Couscous à l'agneau", "Semoule fine, agneau tendre, légumes et pois chiches.", 28.0,
                "Semoule:0.2", "Agneau:0.25", "Pois chiches:0.05", "Légumes de saison:0.25", "Harissa:0.01", "Huile d'olive:0.03");
        plat(plats, "Couscous au poisson", "Semoule fine, poisson frais et légumes, sauce relevée.", 30.0,
                "Semoule:0.2", "Poisson:0.3", "Légumes de saison:0.25", "Harissa:0.01", "Huile d'olive:0.03");
        plat(plats, "Couscous au poulpe", "Semoule fine, poulpe fondant et légumes.", 32.0,
                "Semoule:0.2", "Poulpe:0.25", "Légumes de saison:0.2", "Harissa:0.01", "Huile d'olive:0.03");
        plat(plats, "Mloukhia", "Ragoût traditionnel à la poudre de corète, mijoté longuement avec de la viande.", 26.0,
                "Poudre de mloukhia:0.04", "Agneau:0.2", "Huile d'olive:0.04", "Ail:0.01");
        plat(plats, "Kafteji", "Légumes frits écrasés et œufs, un classique de la rue tunisienne.", 14.0,
                "Poivrons:0.1", "Pommes de terre:0.15", "Tomates:0.1", "Oeufs:2", "Huile de friture:0.1");
        plat(plats, "Ojja merguez", "Merguez et œufs pochés dans une sauce tomate pimentée.", 16.0,
                "Merguez:0.15", "Oeufs:2", "Tomates:0.2", "Poivrons:0.05", "Harissa:0.015", "Huile d'olive:0.03");
        plat(plats, "Marqa Jelbena", "Ragoût de petits pois mijoté à la viande.", 20.0,
                "Légumes de saison:0.25", "Agneau:0.15", "Huile d'olive:0.03");
        plat(plats, "Kamounia", "Ragoût de viande mijoté, parfumé au cumin.", 24.0,
                "Agneau:0.25", "Épices:0.02", "Oignons:0.05", "Huile d'olive:0.03");
        plat(plats, "Riz Djerbien", "Riz de Djerba aux tomates et aux épices, servi avec du poisson.", 22.0,
                "Riz:0.15", "Poisson:0.2", "Tomates:0.1", "Harissa:0.01");
        plat(plats, "Mosli", "Plat mijoté traditionnel aux légumes et à la viande.", 24.0,
                "Agneau:0.2", "Légumes de saison:0.2", "Huile d'olive:0.03");
        plat(plats, "Mahchi (légumes farcis)", "Poivrons, courgettes et tomates farcis à la viande et au riz.", 18.0,
                "Légumes de saison:0.3", "Agneau:0.1", "Riz:0.05", "Tomates:0.1");
        plat(plats, "Makarouna Salsa", "Pâtes à la sauce tomate épicée.", 15.0,
                "Pâtes:0.15", "Tomates:0.15", "Harissa:0.01", "Huile d'olive:0.03", "Oignons:0.03");
        plat(plats, "Poisson à la tunisienne", "Poisson frais, sauce tomate, harissa et citron.", 28.0,
                "Poisson:0.35", "Tomates:0.1", "Harissa:0.01", "Citrons:0.05", "Huile d'olive:0.03");
        plat(plats, "Nwasser au poulet", "Poulet mijoté à la sauce tunisienne parfumée.", 22.0,
                "Poulet:0.3", "Tomates:0.1", "Oignons:0.05", "Huile d'olive:0.03");

        plat(accomp, "Pain Tabouna", "Pain rond cuit au four à bois.", 1.5, "Farine:0.15");
        plat(accomp, "Kesra", "Galette de semoule traditionnelle.", 2.0, "Semoule:0.12");
        plat(accomp, "Mlewi", "Crêpe épaisse de semoule, dorée à la poêle.", 2.5, "Semoule:0.1", "Huile d'olive:0.01");
        plat(accomp, "Tastira", "Poivrons et tomates mijotés à l'huile d'olive.", 5.0,
                "Poivrons:0.1", "Tomates:0.1", "Huile d'olive:0.02");
        plat(accomp, "Harissa traditionnelle", "La pâte de piment qui fait vibrer la cuisine tunisienne.", 1.5,
                "Harissa:0.03", "Huile d'olive:0.01");
        plat(accomp, "Hrous (piment séché pilé)", "Piment séché pilé, pour les amateurs de sensations fortes.", 1.0, "Piments:0.02");
        plat(accomp, "Olives tunisiennes marinées", "Olives marinées aux épices et à l'huile d'olive.", 3.5, "Olives:0.08");
        plat(accomp, "Frites maison", "Pommes de terre fraîches, coupées et frites sur place.", 4.5,
                "Pommes de terre:0.25", "Huile de friture:0.1");

        plat(desserts, "Assida Zgougou", "Crème de pignes d'Alep parfumée, garnie d'amandes.", 7.0,
                "Zgougou:0.05", "Sucre:0.04", "Amandes:0.01");
        plat(desserts, "Assida blanche", "Crème de semoule au miel et au beurre fondu.", 5.5,
                "Semoule:0.06", "Miel:0.03", "Beurre:0.02", "Sucre:0.02");
        plat(desserts, "Makroudh", "Semoule fourrée aux dattes, frite puis trempée dans le miel.", 3.0,
                "Semoule:0.06", "Dattes:0.04", "Miel:0.02", "Huile de friture:0.04");
        plat(desserts, "Zlebia", "Spirales croustillantes plongées dans le sirop de miel.", 3.5,
                "Farine:0.05", "Miel:0.03", "Huile de friture:0.05");
        plat(desserts, "Yoyo tunisien", "Beignet moelleux en couronne, glacé au sucre.", 2.5,
                "Farine:0.05", "Sucre:0.02", "Huile de friture:0.05");
        plat(desserts, "Kaak Warka", "Pâtisserie fine à la pâte d'amande.", 4.0,
                "Amandes:0.04", "Sucre:0.02", "Feuilles de brick:1", "Eau de fleur d'oranger:0.005");
        plat(desserts, "Debla (Oudhnin el Kadi)", "Rosace de pâte frite, nappée de miel.", 4.0,
                "Farine:0.05", "Miel:0.03", "Huile de friture:0.05");
        plat(desserts, "Baklawa tunisienne", "Feuilletés aux amandes et au miel.", 5.0,
                "Feuilles de brick:3", "Amandes:0.04", "Miel:0.03", "Beurre:0.01");
        plat(desserts, "Kaaber Ellouz", "Petites boules de pâte d'amande parfumées à la fleur d'oranger.", 3.5,
                "Amandes:0.05", "Sucre:0.03", "Eau de fleur d'oranger:0.005");
        plat(desserts, "Dattes farcies aux amandes", "Dattes fondantes garnies d'une amande.", 4.5,
                "Dattes:0.08", "Amandes:0.02");

        plat(boissons, "Thé tunisien aux pignons", "Le thé à la menthe, couronné de pignons de pin.", 4.5,
                "Thé:0.005", "Menthe:0.005", "Sucre:0.02", "Pignons de pin:0.01");
        plat(boissons, "Thé aux amandes", "Thé sucré servi avec des amandes.", 4.5,
                "Thé:0.005", "Sucre:0.02", "Amandes:0.015", "Menthe:0.005");
        plat(boissons, "Citronnade tunisienne", "Citrons pressés, menthe fraîche et sucre.", 4.0,
                "Citrons:0.15", "Sucre:0.03", "Menthe:0.005");
        plat(boissons, "Rozata (orgeat)", "Boisson fraîche d'orgeat à la fleur d'oranger.", 4.0,
                "Amandes:0.03", "Sucre:0.03", "Eau de fleur d'oranger:0.005");
        plat(boissons, "Jus de grenade", "Grenades pressées à la commande.", 6.0, "Grenades:0.4");
        plat(boissons, "Jus d'orange frais", "Oranges pressées à la commande.", 5.0, "Oranges:0.4");
        plat(boissons, "Jus de figues de barbarie", "Le jus des figues de barbarie, doux et rafraîchissant.", 6.0,
                "Figues de barbarie:0.35", "Sucre:0.01");
        plat(boissons, "Café turc tunisien", "Café fort et parfumé, servi dans sa petite tasse.", 3.0,
                "Café:0.012", "Sucre:0.01");
        plat(boissons, "Boga Lime", "Le soda tunisien au citron vert.", 3.0, "Boga Lime:1");
        plat(boissons, "Boga Cidre", "Le soda tunisien à la pomme.", 3.0, "Boga Cidre:1");
        plat(boissons, "Apla", "Soda tunisien bien frais.", 2.5, "Apla:1");
    }

    // ------------------------------------------------------------------ tables & livreurs
    private void creerTables() {
        int[] capacites = {2, 2, 2, 4, 4, 4, 4, 6, 6, 8};
        for (int i = 0; i < capacites.length; i++) {
            tableRepo.save(TableRestaurant.builder().numero(i + 1).capacite(capacites[i]).active(true).build());
        }
    }

    private void creerLivreurs() {
        livreurRepo.save(Livreur.builder().prenom("Mohamed").nom("Ben Ali").telephone("50111222").disponible(true).build());
        livreurRepo.save(Livreur.builder().prenom("Sami").nom("Trabelsi").telephone("50333444").disponible(true).build());
        livreurRepo.save(Livreur.builder().prenom("Yassine").nom("Gharbi").telephone("50555666").disponible(true).build());
    }

    // ------------------------------------------------------------------ outils
    private void ing(String nom, String unite, double stock, double seuil) {
        Ingredient i = new Ingredient();
        i.setNom(nom);
        i.setUnite(unite);
        i.setQuantiteStock(stock);
        i.setSeuilAlerte(seuil);
        ingredients.put(nom, ingredientRepo.save(i));
    }

    private Categorie categorie(String nom, String description) {
        Categorie c = new Categorie();
        c.setNom(nom);
        c.setDescription(description);
        return categorieRepo.save(c);
    }

    private void plat(Categorie categorie, String nom, String description, double prix, String... recette) {
        Plat p = new Plat();
        p.setNom(nom);
        p.setDescription(description);
        p.setPrix(prix);
        p.setDisponible(true);
        p.setCategorie(categorie);
        for (String ligne : recette) {
            int sep = ligne.lastIndexOf(':');
            String nomIngredient = ligne.substring(0, sep);
            double quantite = Double.parseDouble(ligne.substring(sep + 1));
            Ingredient ingredient = ingredients.get(nomIngredient);
            if (ingredient == null) {
                throw new IllegalStateException("Ingrédient inconnu dans la carte : " + nomIngredient);
            }
            PlatIngredient pi = new PlatIngredient();
            pi.setPlat(p);
            pi.setIngredient(ingredient);
            pi.setQuantiteNecessaire(quantite);
            p.getRecette().add(pi);
        }
        platRepo.save(p);
    }
}
