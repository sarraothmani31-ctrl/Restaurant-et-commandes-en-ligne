package tn.fst.restaurant_et_commandes_en_ligne.carte.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;

import java.util.List;

public record PlatRequest(
        @NotBlank String nom,
        String description,
        @NotNull @Positive Double prix,
        Boolean disponible,
        @NotNull Long categorieId,
        List<@Valid LigneRecette> recette) {

    public record LigneRecette(@NotNull Long ingredientId, @NotNull @Positive Double quantiteNecessaire) {
    }
}

