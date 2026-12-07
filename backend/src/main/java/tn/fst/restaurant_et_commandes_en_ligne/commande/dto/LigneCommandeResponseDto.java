package tn.fst.restaurant_et_commandes_en_ligne.commande.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LigneCommandeResponseDto {

    private Long id;
    private Long platId;
    private String platNom;
    private Integer quantite;
    private Double prixUnitaire;
    private Double sousTotal;
}
