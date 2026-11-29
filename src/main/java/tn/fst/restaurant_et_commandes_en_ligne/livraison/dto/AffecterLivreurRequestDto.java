package tn.fst.restaurant_et_commandes_en_ligne.livraison.dto;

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
public class AffecterLivreurRequestDto {

    private Long livreurId;
}
