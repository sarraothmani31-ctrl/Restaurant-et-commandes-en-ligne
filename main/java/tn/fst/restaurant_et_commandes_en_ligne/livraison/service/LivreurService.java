package tn.fst.restaurant_et_commandes_en_ligne.livraison.service;

import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivreurRequestDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivreurResponseDto;

import java.util.List;

public interface LivreurService {

    LivreurResponseDto enregistrerLivreur(LivreurRequestDto requete);

    List<LivreurResponseDto> listerLivreurs(Boolean disponible);

    LivreurResponseDto obtenirLivreur(Long id);

    LivreurResponseDto modifierLivreur(Long id, LivreurRequestDto requete);

    LivreurResponseDto changerDisponibilite(Long id, Boolean disponible);

    void supprimerLivreur(Long id);
}
