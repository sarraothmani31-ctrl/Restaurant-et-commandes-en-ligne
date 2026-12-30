package tn.fst.restaurant_et_commandes_en_ligne.statistique.dto;


import java.time.LocalDate;

public record VenteJour(LocalDate jour, Long nombreCommandes, Double total) {}