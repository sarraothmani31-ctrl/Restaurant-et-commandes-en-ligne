package tn.fst.restaurant_et_commandes_en_ligne.commande.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.TypeCommande;

import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CommandeRequestDto {

    @NotNull(message = "Le type de commande est obligatoire")
    private TypeCommande type;

    @NotBlank(message = "Le nom du client est obligatoire")
    private String nomClient;

    @NotBlank(message = "Le téléphone du client est obligatoire")
    private String telephoneClient;

    @NotEmpty(message = "Une commande doit contenir au moins une ligne")
    @Valid
    private List<LigneCommandeRequestDto> lignes;
}
