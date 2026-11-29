package tn.fst.restaurant_et_commandes_en_ligne.livraison.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutLivraison;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LivraisonResponseDto {

    private Long id;
    private String adresseLivraison;
    private LocalDateTime dateLivraison;
    private StatutLivraison statut;

    private Long commandeId;
    private String nomClient;
    private String telephoneClient;
    private Double montantTotal;

    private Long livreurId;
    private String livreurNomComplet;
    private String livreurTelephone;
}
