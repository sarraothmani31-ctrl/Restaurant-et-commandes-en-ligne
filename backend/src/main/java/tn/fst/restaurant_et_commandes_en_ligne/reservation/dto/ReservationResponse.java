package tn.fst.restaurant_et_commandes_en_ligne.reservation.dto;

import tn.fst.restaurant_et_commandes_en_ligne.reservation.entity.StatutReservation;

import java.time.LocalDate;
import java.time.LocalTime;

public record ReservationResponse(
        Long id, Long tableId,Integer numeroTable,
        LocalDate dateReservation , LocalTime heure,
        Integer nombrePersonnes,
        StatutReservation statut ,
        String nomClient,
        String telephoneClient) {}
