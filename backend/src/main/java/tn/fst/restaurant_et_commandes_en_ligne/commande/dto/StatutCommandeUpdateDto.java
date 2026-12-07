package tn.fst.restaurant_et_commandes_en_ligne.commande.dto;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutCommande;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StatutCommandeUpdateDto {

    @NotNull(message = "Le statut est obligatoire")
    private StatutCommande statut;
}
