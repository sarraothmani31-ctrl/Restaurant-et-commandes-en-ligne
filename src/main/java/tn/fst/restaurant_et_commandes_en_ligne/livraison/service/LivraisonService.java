package tn.fst.restaurant_et_commandes_en_ligne.livraison.service;

import java.util.List;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutLivraison;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.*;

public interface LivraisonService {

    LivraisonResponseDto planifier(LivraisonRequestDto dto);

    List<LivraisonResponseDto> consulterTout(StatutLivraison statut, Long idLivreur, Long idCommande);

    List<LivraisonResponseDto> consulterParLivreur(Long idLivreur, StatutLivraison statut);

    LivraisonResponseDto consulterParId(Long id);

    LivraisonResponseDto modifierInformations(Long id, LivraisonUpdateDto dto);

    LivraisonResponseDto affecter(Long idLivraison, Long idLivreur);

    LivraisonResponseDto evoluerStatut(Long idLivraison, StatutLivraison cible);

    void retirer(Long id);
}
