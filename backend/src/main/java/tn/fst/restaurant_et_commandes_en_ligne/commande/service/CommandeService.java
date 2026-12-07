package tn.fst.restaurant_et_commandes_en_ligne.commande.service;

import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.CommandeRequestDto;
import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.CommandeResponseDto;
import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.CommandeUpdateDto;
import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.LigneCommandeResponseDto;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.TypeCommande;

import java.time.LocalDate;
import java.util.List;

public interface CommandeService {

    CommandeResponseDto creer(CommandeRequestDto dto);

    List<CommandeResponseDto> consulterTout(StatutCommande statut, TypeCommande type, String client, LocalDate date);

    CommandeResponseDto consulterParId(Long id);

    List<LigneCommandeResponseDto> consulterLignes(Long idCommande);

    List<CommandeResponseDto> consulterParPlat(Long idPlat);

    List<CommandeResponseDto> consulterParTelephone(String telephone);

    CommandeResponseDto modifierInformations(Long id, CommandeUpdateDto dto);

    CommandeResponseDto evoluerStatut(Long id, StatutCommande cible);

    void retirer(Long id);
}
