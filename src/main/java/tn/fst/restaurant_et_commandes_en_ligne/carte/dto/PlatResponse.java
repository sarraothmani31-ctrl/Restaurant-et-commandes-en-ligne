package tn.fst.restaurant_et_commandes_en_ligne.carte.dto;

import java.util.List;

public record PlatResponse(
        Long id,
        String nom,
        String description,
        Double prix,
        Boolean disponible,
        Long categorieId,
        String categorieNom,
        List<LigneRecetteResponse> recette) {

    public record LigneRecetteResponse(Long ingredientId, String ingredientNom,
                                       String unite, Double quantiteNecessaire) {
    }
}

