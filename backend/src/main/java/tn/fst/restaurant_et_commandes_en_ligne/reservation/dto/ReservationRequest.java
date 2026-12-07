package tn.fst.restaurant_et_commandes_en_ligne.reservation.dto;

import jakarta.validation.constraints.FutureOrPresent;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;

import java.time.LocalDate;
import java.time.LocalTime;

public record ReservationRequest(
        @NotNull Long tableId,
        @NotNull @FutureOrPresent LocalDate dateReservation,
        @NotNull LocalTime heure,
        @NotNull @Positive Integer nombrePersonnes,
        @NotBlank String nomClient,
        @NotBlank String telephoneClient) {}
