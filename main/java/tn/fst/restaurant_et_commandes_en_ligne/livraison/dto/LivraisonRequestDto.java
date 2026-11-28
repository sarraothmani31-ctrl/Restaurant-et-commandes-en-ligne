package tn.fst.restaurant_et_commandes_en_ligne.livraison.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LivraisonRequestDto {

    private Long commandeId;
    private String adresseLivraison;
    private LocalDateTime dateLivraison;
    private Long livreurId;
}
