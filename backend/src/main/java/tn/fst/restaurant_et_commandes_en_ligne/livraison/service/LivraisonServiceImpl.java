package tn.fst.restaurant_et_commandes_en_ligne.livraison.service;

import java.time.LocalDateTime;
import java.util.List;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.Commande;
import tn.fst.restaurant_et_commandes_en_ligne.commande.repository.CommandeRepository;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.*;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.*;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.*;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.entity.*;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.repository.*;

@Service
@RequiredArgsConstructor
@Transactional
public class LivraisonServiceImpl implements LivraisonService {

    private static final List<StatutLivraison> ETATS_NON_REPLANIFIABLES = List.of(
            StatutLivraison.A_AFFECTER,
            StatutLivraison.EN_COURS,
            StatutLivraison.LIVREE
    );

    private final LivraisonRepository livraisonRepo;
    private final LivreurRepository livreurRepo;
    private final CommandeRepository commandeRepo;
    private final LivraisonMapper mapper;

    @Override
    public LivraisonResponseDto planifier(LivraisonRequestDto dto) {
        if (dto == null || dto.getCommandeId() == null || estVide(dto.getAdresseLivraison())) {
            throw new BusinessException("La commande et l'adresse de livraison sont obligatoires");
        }

        Commande cmd = commandeRepo.findById(dto.getCommandeId())
                .orElseThrow(() -> new ResourceNotFoundException("Commande", "id", dto.getCommandeId()));

        if (cmd.getType() != TypeCommande.LIVRAISON) {
            throw new BusinessException("Seule une commande de type LIVRAISON peut avoir une livraison");
        }
        if (cmd.getStatut() == StatutCommande.ANNULEE) {
            throw new BusinessException("Impossible de livrer une commande annulée");
        }
        if (livraisonRepo.existsByCommandeIdAndStatutIn(cmd.getId(), ETATS_NON_REPLANIFIABLES)) {
            throw new ConflictException("Cette commande dispose déjà d'une livraison active ou terminée");
        }

        Livraison nouvelle = Livraison.builder()
                .adresseLivraison(dto.getAdresseLivraison().trim())
                .dateLivraison(dto.getDateLivraison())
                .statut(StatutLivraison.A_AFFECTER)
                .commande(cmd)
                .build();

        if (dto.getLivreurId() != null) {
            associerLivreur(nouvelle, chargerLivreur(dto.getLivreurId()));
        }

        return mapper.toLivraisonDto(livraisonRepo.save(nouvelle));
    }

    @Override
    @Transactional(readOnly = true)
    public List<LivraisonResponseDto> consulterTout(StatutLivraison statut, Long idLivreur, Long idCommande) {
        List<Livraison> donnees;
        if (idLivreur != null && statut != null) {
            donnees = livraisonRepo.findByLivreurIdAndStatut(idLivreur, statut);
        } else if (idLivreur != null) {
            donnees = livraisonRepo.findByLivreurId(idLivreur);
        } else if (idCommande != null) {
            donnees = livraisonRepo.findByCommandeId(idCommande).stream()
                    .filter(el -> statut == null || el.getStatut() == statut)
                    .toList();
        } else if (statut != null) {
            donnees = livraisonRepo.findByStatut(statut);
        } else {
            donnees = livraisonRepo.findAll();
        }
        return donnees.stream().map(mapper::toLivraisonDto).toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<LivraisonResponseDto> consulterParLivreur(Long idLivreur, StatutLivraison statut) {
        if (!livreurRepo.existsById(idLivreur)) {
            throw new ResourceNotFoundException("Livreur", "id", idLivreur);
        }
        List<Livraison> donnees = (statut != null)
                ? livraisonRepo.findByLivreurIdAndStatut(idLivreur, statut)
                : livraisonRepo.findByLivreurId(idLivreur);
        return donnees.stream().map(mapper::toLivraisonDto).toList();
    }

    @Override
    @Transactional(readOnly = true)
    public LivraisonResponseDto consulterParId(Long id) {
        return mapper.toLivraisonDto(chargerLivraison(id));
    }

    @Override
    public LivraisonResponseDto modifierInformations(Long id, LivraisonUpdateDto dto) {
        if (dto == null) {
            throw new BusinessException("Aucune donnée de modification fournie");
        }
        Livraison entite = chargerLivraison(id);
        if (estCloturee(entite.getStatut())) {
            throw new BusinessException("Une livraison clôturée n'est plus modifiable");
        }
        if (dto.getAdresseLivraison() != null) {
            if (estVide(dto.getAdresseLivraison())) {
                throw new BusinessException("L'adresse de livraison ne doit pas être vide");
            }
            entite.setAdresseLivraison(dto.getAdresseLivraison().trim());
        }
        if (dto.getDateLivraison() != null) {
            entite.setDateLivraison(dto.getDateLivraison());
        }
        return mapper.toLivraisonDto(livraisonRepo.save(entite));
    }

    @Override
    public LivraisonResponseDto affecter(Long idLivraison, Long idLivreur) {
        if (idLivreur == null) {
            throw new BusinessException("L'identifiant du livreur est obligatoire");
        }
        Livraison entite = chargerLivraison(idLivraison);
        if (entite.getStatut() != StatutLivraison.A_AFFECTER) {
            throw new BusinessException("L'affectation n'est autorisée que pour le statut A_AFFECTER");
        }
        associerLivreur(entite, chargerLivreur(idLivreur));
        return mapper.toLivraisonDto(livraisonRepo.save(entite));
    }

    @Override
    public LivraisonResponseDto evoluerStatut(Long idLivraison, StatutLivraison cible) {
        if (cible == null) {
            throw new BusinessException("Le statut cible est obligatoire");
        }
        Livraison entite = chargerLivraison(idLivraison);
        StatutLivraison depart = entite.getStatut();

        if (estCloturee(depart)) {
            throw new BusinessException("Impossible de modifier une livraison déjà au statut " + depart);
        }
        if (depart == cible) {
            throw new BusinessException("La livraison est déjà au statut " + cible);
        }
        controlerTransition(entite, depart, cible);

        entite.setStatut(cible);
        if (estCloturee(cible)) {
            finaliserLivraison(entite, cible);
        }
        return mapper.toLivraisonDto(livraisonRepo.save(entite));
    }

    @Override
    public void retirer(Long id) {
        Livraison entite = chargerLivraison(id);
        if (entite.getStatut() != StatutLivraison.A_AFFECTER) {
            throw new BusinessException("Seule une livraison au statut A_AFFECTER peut être supprimée");
        }
        livraisonRepo.delete(entite);
    }

    private void associerLivreur(Livraison livraison, Livreur livreur) {
        if (!Boolean.TRUE.equals(livreur.getDisponible())
                || livraisonRepo.existsByLivreurIdAndStatut(livreur.getId(), StatutLivraison.EN_COURS)) {
            throw new BusinessException("Le livreur demandé n'est pas disponible");
        }
        livreur.setDisponible(false);
        livreurRepo.save(livreur);
        livraison.setLivreur(livreur);
        livraison.setStatut(StatutLivraison.EN_COURS);
    }

    private void controlerTransition(Livraison livraison, StatutLivraison depart, StatutLivraison cible) {
        if (depart == StatutLivraison.A_AFFECTER) {
            if (cible == StatutLivraison.LIVREE) {
                throw new BusinessException("La livraison doit passer par EN_COURS avant LIVREE");
            }
            if (cible == StatutLivraison.EN_COURS && livraison.getLivreur() == null) {
                throw new BusinessException("Aucun livreur n'est encore affecté à cette livraison");
            }
        } else if (depart == StatutLivraison.EN_COURS && cible == StatutLivraison.A_AFFECTER) {
            throw new BusinessException("Impossible de ramener une livraison EN_COURS vers A_AFFECTER");
        }
    }

    private void finaliserLivraison(Livraison livraison, StatutLivraison etatFinal) {
        if (livraison.getDateLivraison() == null) {
            livraison.setDateLivraison(LocalDateTime.now());
        }
        if (livraison.getLivreur() != null) {
            Livreur livreur = livraison.getLivreur();
            livreur.setDisponible(true);
            livreurRepo.save(livreur);
        }
        if (etatFinal == StatutLivraison.LIVREE && livraison.getCommande() != null) {
            Commande commande = livraison.getCommande();
            commande.setStatut(StatutCommande.TERMINEE);
            commandeRepo.save(commande);
        }
    }

    private boolean estCloturee(StatutLivraison statut) {
        return statut == StatutLivraison.LIVREE || statut == StatutLivraison.ECHOUEE;
    }

    private Livraison chargerLivraison(Long id) {
        return livraisonRepo.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Livraison", "id", id));
    }

    private Livreur chargerLivreur(Long id) {
        return livreurRepo.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Livreur", "id", id));
    }

    private boolean estVide(String chaine) {
        return chaine == null || chaine.trim().isEmpty();
    }
}
