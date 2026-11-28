package tn.fst.restaurant_et_commandes_en_ligne.reservation.dto;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;



public record TableRestaurantRequest(
        @NotNull @Positive Integer numero,
        @NotNull @Positive Integer capacite,
        Boolean active) {}
