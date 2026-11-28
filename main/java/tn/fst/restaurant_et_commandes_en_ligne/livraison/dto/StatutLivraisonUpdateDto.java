package tn.fst.restaurant_et_commandes_en_ligne.livraison.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutLivraison;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StatutLivraisonUpdateDto {

    private StatutLivraison statut;
}
