# 🇹🇳 BNAYNA — Plateforme de gestion du restaurant

Application **réservée à l'équipe du restaurant** (aucune interface client) :
le responsable enregistre lui-même les réservations et les commandes après avoir échangé avec le client.

```
BNAYNA/
├── backend/    ← API Spring Boot (port 8089) + MySQL/MariaDB
└── frontend/   ← Application de gestion React + Vite (port 5173)
```

## 1. Prérequis

| Outil | Version |
|---|---|
| Java (JDK) | **17 ou plus** — et `JAVA_HOME` doit pointer dessus (pas sur Java 8 !) |
| MySQL / MariaDB | port **3307** par défaut (voir ci-dessous) |
| Node.js | 18 ou plus |

## 2. Lancer le backend

1. Démarre MySQL/MariaDB. Le backend se connecte à `localhost:3307`, utilisateur `root`, sans mot de passe
   (`backend/src/main/resources/application.properties` — à adapter si besoin). La base `restaurant_db` est créée automatiquement.
2. Terminal PowerShell :
   ```powershell
   $env:JAVA_HOME = "C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot"   # adapter au JDK 17 installé
   cd backend
   ./mvnw spring-boot:run
   ```
   (ou lancer `RestaurantEtCommandesEnLigneApplication` depuis IntelliJ).
3. Au **premier démarrage**, la base est remplie avec la carte du PDF (54 plats, 5 catégories), les ingrédients, 10 tables et 3 livreurs.

## 3. Lancer le frontend

```bash
cd frontend
npm install
npm run dev
```
Ouvre **http://localhost:5173**. Si le backend n'est pas sur `http://localhost:8089`, modifie `frontend/.env` (`VITE_API_URL`).

## 4. Utilisation

| Page | Ce que fait le responsable |
|---|---|
| **Tableau de bord** | Chiffre d'affaires du jour, commandes en attente, livraisons à affecter, alertes de stock, raccourcis « + Nouvelle commande / réservation » |
| **Commandes** | **+ Nouvelle commande** (sur place / à emporter / livraison, choix des plats, adresse si livraison) · valider (→ déduit le stock) · prête · terminer · annuler (remet le stock) · **🖨 Imprimer l'addition** (apparaît quand la commande est *Terminée*) |
| **Livraisons** | Tableau en colonnes (à affecter / en cours / livrée / échouée), affectation d'un livreur, gestion des livreurs |
| **Réservations** | **+ Nouvelle réservation** (date, heure, personnes → tables libres → nom/téléphone du client) · client arrivé / annuler · gestion des tables |
| **Stock** | Ingrédients, jauges, alertes, réapprovisionnement |
| **Carte** | Catégories, plats (prix, disponibilité, recette liée au stock) |

### 🖨 Imprimer l'addition
Sur une commande *Terminée*, le bouton ouvre la boîte d'impression du navigateur avec un **ticket** (logo, n° de commande,
lignes, total en DT). Choisis ton imprimante (ou « Enregistrer au format PDF »).

## 5. Liens avec le backend

Mêmes entités et mêmes noms de champs que les DTO (`Plat`, `Categorie`, `Commande`, `Livraison`/`Livreur`,
`Reservation`/`TableRestaurant`, `Ingredient`). Tous les appels sont dans `frontend/src/api.js`.
Une commande de type livraison crée la commande (`POST /api/commandes`) puis la livraison (`POST /api/livraisons`).

Le backend exige un nom et un téléphone pour toute commande : pour le *sur place* / *à emporter*, ils sont facultatifs
dans le formulaire (valeurs par défaut « Client sur place » et « - »).

## 6. Modifications du backend

* `common/config/DataSeeder.java` (nouveau) : remplit la base au premier démarrage (désactivable : `app.seed.enabled=false`).
* `application.properties` : `app.seed.enabled`, dialecte MariaDB (`spring.jpa.database-platform`) et `open-in-view` explicite.
  Si tu utilises **MySQL 8**, supprime la ligne `spring.jpa.database-platform`.

⚠️ Le PDF ne contient pas de prix : prix (DT), descriptions et recettes du `DataSeeder` sont des **valeurs d'exemple**.
Corrige-les dans la page **Carte**. Pour repartir de zéro : supprime la base `restaurant_db` et relance le backend.

## 7. Bon à savoir

* Il n'y a **pas de connexion/mot de passe** (le backend n'en a pas). Comme l'application est réservée au personnel,
  ne l'expose pas sur Internet sans ajouter une authentification (Spring Security).
* Les écrans se rafraîchissent automatiquement toutes les 15–20 secondes.
* `npm install` signale quelques « vulnerabilities » : ce sont des outils de développement, sans effet ici.

## 8. Problèmes fréquents

| Symptôme | Solution |
|---|---|
| `class file version 61.0 … only recognizes up to 52.0` | `JAVA_HOME` pointe sur Java 8 → le mettre sur le JDK 17 |
| « Impossible de joindre le serveur » | Backend non lancé ou `VITE_API_URL` incorrect |
| Carte vide | La base avait déjà des données : supprimer `restaurant_db` et relancer le backend |
| « Stock insuffisant » à la validation | Réapprovisionner l'ingrédient dans **Stock** |

## 9. Structure du frontend

```
frontend/src/
├── api.js · utils.js · styles.css
├── components/  ui.jsx (toasts, modales…) · NouvelleCommande · NouvelleReservation · Ticket (addition)
└── pages/       Dashboard · AdminCommandes · AdminLivraisons · AdminReservations · AdminStock · AdminCarte
```
