package tn.fst.restaurant_et_commandes_en_ligne.reservation.dto;

import java.time.LocalDate;

public record ResumeVentes(
        LocalDate debut, LocalDate fin,
        Double chiffreAffaires,
        Long nombreCommandes,
        Double panierMoyen) {}
