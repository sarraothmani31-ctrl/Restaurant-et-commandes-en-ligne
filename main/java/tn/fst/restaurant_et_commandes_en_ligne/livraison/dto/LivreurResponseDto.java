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
public class LivreurResponseDto {

    private Long id;
    private String nom;
    private String prenom;
    private String telephone;
    private Boolean disponible;
}
