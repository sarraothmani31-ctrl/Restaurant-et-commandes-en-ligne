package tn.fst.restaurant_et_commandes_en_ligne.commande.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.TypeCommande;

import java.time.LocalDateTime;
import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CommandeResponseDto {

    private Long id;
    private LocalDateTime dateCommande;
    private Double montantTotal;
    private TypeCommande type;
    private StatutCommande statut;
    private String nomClient;
    private String telephoneClient;
    private List<LigneCommandeResponseDto> lignes;
}
