package tn.fst.restaurant_et_commandes_en_ligne.commande.dto;

import org.springframework.stereotype.Component;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.Commande;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.LigneCommande;

import java.util.List;

@Component
public class CommandeMapper {

    public LigneCommandeResponseDto toLigneDto(LigneCommande ligne) {
        return LigneCommandeResponseDto.builder()
                .id(ligne.getId())
                .platId(ligne.getPlat() != null ? ligne.getPlat().getId() : null)
                .platNom(ligne.getPlat() != null ? ligne.getPlat().getNom() : null)
                .quantite(ligne.getQuantite())
                .prixUnitaire(ligne.getPrixUnitaire())
                .sousTotal(ligne.getSousTotal())
                .build();
    }

    public CommandeResponseDto toCommandeDto(Commande commande) {
        List<LigneCommandeResponseDto> lignes = commande.getLignes().stream()
                .map(this::toLigneDto)
                .toList();

        return CommandeResponseDto.builder()
                .id(commande.getId())
                .dateCommande(commande.getDateCommande())
                .montantTotal(commande.getMontantTotal())
                .type(commande.getType())
                .statut(commande.getStatut())
                .nomClient(commande.getNomClient())
                .telephoneClient(commande.getTelephoneClient())
                .lignes(lignes)
                .build();
    }
}
