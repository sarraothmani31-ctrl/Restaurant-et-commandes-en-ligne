package tn.fst.restaurant_et_commandes_en_ligne.livraison.dto;

import org.springframework.stereotype.Component;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.Commande;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.entity.Livraison;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.entity.Livreur;

@Component
public class LivraisonMapper {

    public LivreurResponseDto toLivreurDto(Livreur livreur) {
        return LivreurResponseDto.builder()
                .id(livreur.getId())
                .nom(livreur.getNom())
                .prenom(livreur.getPrenom())
                .telephone(livreur.getTelephone())
                .disponible(livreur.getDisponible())
                .build();
    }

    public LivraisonResponseDto toLivraisonDto(Livraison livraison) {
        Commande commande = livraison.getCommande();
        Livreur livreur = livraison.getLivreur();

        return LivraisonResponseDto.builder()
                .id(livraison.getId())
                .adresseLivraison(livraison.getAdresseLivraison())
                .dateLivraison(livraison.getDateLivraison())
                .statut(livraison.getStatut())
                .commandeId(commande != null ? commande.getId() : null)
                .nomClient(commande != null ? commande.getNomClient() : null)
                .telephoneClient(commande != null ? commande.getTelephoneClient() : null)
                .montantTotal(commande != null ? commande.getMontantTotal() : null)
                .livreurId(livreur != null ? livreur.getId() : null)
                .livreurNomComplet(livreur != null ? livreur.getPrenom() + " " + livreur.getNom() : null)
                .livreurTelephone(livreur != null ? livreur.getTelephone() : null)
                .build();
    }
}
