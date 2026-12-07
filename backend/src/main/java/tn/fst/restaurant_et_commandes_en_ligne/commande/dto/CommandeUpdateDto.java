package tn.fst.restaurant_et_commandes_en_ligne.commande.dto;

import jakarta.validation.Valid;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;

/** Tous les champs sont optionnels : seuls ceux fournis sont modifiés. */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CommandeUpdateDto {

    private String nomClient;
    private String telephoneClient;

    /** Si renseignée, remplace entièrement les lignes de la commande. */
    @Valid
    private List<LigneCommandeRequestDto> lignes;
}
