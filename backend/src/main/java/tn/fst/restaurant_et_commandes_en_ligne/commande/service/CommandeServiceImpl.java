package tn.fst.restaurant_et_commandes_en_ligne.commande.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.Plat;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.PlatIngredient;
import tn.fst.restaurant_et_commandes_en_ligne.carte.service.PlatService;
import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.*;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.Commande;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.LigneCommande;
import tn.fst.restaurant_et_commandes_en_ligne.commande.repository.CommandeRepository;
import tn.fst.restaurant_et_commandes_en_ligne.commande.repository.LigneCommandeRepository;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutLivraison;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.TypeCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.BusinessException;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ConflictException;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ResourceNotFoundException;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.repository.LivraisonRepository;
import tn.fst.restaurant_et_commandes_en_ligne.stock.service.IngredientService;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Service
@RequiredArgsConstructor
@Transactional
public class CommandeServiceImpl implements CommandeService {

    /** Cycle de vie d'une commande : EN_ATTENTE -> EN_PREPARATION -> PRETE -> TERMINEE (ANNULEE possible avant PRETE). */
    private static final Map<StatutCommande, Set<StatutCommande>> TRANSITIONS = Map.of(
            StatutCommande.EN_ATTENTE, Set.of(StatutCommande.EN_PREPARATION, StatutCommande.ANNULEE),
            StatutCommande.EN_PREPARATION, Set.of(StatutCommande.PRETE, StatutCommande.ANNULEE),
            StatutCommande.PRETE, Set.of(StatutCommande.TERMINEE)
    );

    private static final List<StatutLivraison> LIVRAISONS_BLOQUANT_ANNULATION = List.of(
            StatutLivraison.EN_COURS,
            StatutLivraison.LIVREE
    );

    private final CommandeRepository commandeRepo;
    private final LigneCommandeRepository ligneRepo;
    private final LivraisonRepository livraisonRepo;
    private final PlatService platService;
    private final IngredientService ingredientService;
    private final CommandeMapper mapper;

    // ------------------------------------------------------------------ création

    @Override
    public CommandeResponseDto creer(CommandeRequestDto dto) {
        if (dto == null || dto.getType() == null
                || estVide(dto.getNomClient()) || estVide(dto.getTelephoneClient())) {
            throw new BusinessException("Le type, le nom et le téléphone du client sont obligatoires");
        }

        Commande commande = Commande.builder()
                .dateCommande(LocalDateTime.now())
                .montantTotal(0.0)
                .type(dto.getType())
                .statut(StatutCommande.EN_ATTENTE)
                .nomClient(dto.getNomClient().trim())
                .telephoneClient(dto.getTelephoneClient().trim())
                .build();

        remplacerLignes(commande, dto.getLignes());

        return mapper.toCommandeDto(commandeRepo.save(commande));
    }

    // ------------------------------------------------------------------ consultation

    @Override
    @Transactional(readOnly = true)
    public List<CommandeResponseDto> consulterTout(StatutCommande statut, TypeCommande type,
                                                   String client, LocalDate date) {
        List<Commande> base;
        if (date != null) {
            base = commandeRepo.findByDateCommandeBetweenOrderByDateCommandeDesc(
                    date.atStartOfDay(), date.plusDays(1).atStartOfDay().minusNanos(1));
        } else if (statut != null && type != null) {
            base = commandeRepo.findByStatutAndTypeOrderByDateCommandeDesc(statut, type);
        } else if (statut != null) {
            base = commandeRepo.findByStatutOrderByDateCommandeDesc(statut);
        } else if (type != null) {
            base = commandeRepo.findByTypeOrderByDateCommandeDesc(type);
        } else {
            base = commandeRepo.findAllByOrderByDateCommandeDesc();
        }

        String recherche = estVide(client) ? null : client.trim().toLowerCase();

        return base.stream()
                .filter(c -> statut == null || c.getStatut() == statut)
                .filter(c -> type == null || c.getType() == type)
                .filter(c -> recherche == null || c.getNomClient().toLowerCase().contains(recherche))
                .map(mapper::toCommandeDto)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public CommandeResponseDto consulterParId(Long id) {
        return mapper.toCommandeDto(chargerCommande(id));
    }

    @Override
    @Transactional(readOnly = true)
    public List<LigneCommandeResponseDto> consulterLignes(Long idCommande) {
        if (!commandeRepo.existsById(idCommande)) {
            throw new ResourceNotFoundException("Commande", "id", idCommande);
        }
        return ligneRepo.findByCommandeId(idCommande).stream()
                .map(mapper::toLigneDto)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<CommandeResponseDto> consulterParPlat(Long idPlat) {
        platService.getPlat(idPlat); // lève ResourceNotFoundException si le plat n'existe pas
        return ligneRepo.findByPlatId(idPlat).stream()
                .map(LigneCommande::getCommande)
                .distinct()
                .sorted(Comparator.comparing(Commande::getDateCommande).reversed())
                .map(mapper::toCommandeDto)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public List<CommandeResponseDto> consulterParTelephone(String telephone) {
        if (estVide(telephone)) {
            throw new BusinessException("Le numéro de téléphone est obligatoire");
        }
        return commandeRepo.findByTelephoneClientOrderByDateCommandeDesc(telephone.trim()).stream()
                .map(mapper::toCommandeDto)
                .toList();
    }

    // ------------------------------------------------------------------ modification

    @Override
    public CommandeResponseDto modifierInformations(Long id, CommandeUpdateDto dto) {
        if (dto == null) {
            throw new BusinessException("Aucune donnée de modification fournie");
        }
        Commande commande = chargerCommande(id);
        if (commande.getStatut() != StatutCommande.EN_ATTENTE) {
            throw new BusinessException("Seule une commande EN_ATTENTE peut être modifiée");
        }
        if (dto.getNomClient() != null) {
            if (estVide(dto.getNomClient())) {
                throw new BusinessException("Le nom du client ne doit pas être vide");
            }
            commande.setNomClient(dto.getNomClient().trim());
        }
        if (dto.getTelephoneClient() != null) {
            if (estVide(dto.getTelephoneClient())) {
                throw new BusinessException("Le téléphone du client ne doit pas être vide");
            }
            commande.setTelephoneClient(dto.getTelephoneClient().trim());
        }
        if (dto.getLignes() != null) {
            remplacerLignes(commande, dto.getLignes());
        }
        return mapper.toCommandeDto(commandeRepo.save(commande));
    }

    @Override
    public CommandeResponseDto evoluerStatut(Long id, StatutCommande cible) {
        if (cible == null) {
            throw new BusinessException("Le statut cible est obligatoire");
        }
        Commande commande = chargerCommande(id);
        StatutCommande depart = commande.getStatut();

        if (depart == StatutCommande.TERMINEE || depart == StatutCommande.ANNULEE) {
            throw new BusinessException("Impossible de modifier une commande déjà au statut " + depart);
        }
        if (depart == cible) {
            throw new BusinessException("La commande est déjà au statut " + cible);
        }
        if (!TRANSITIONS.getOrDefault(depart, Set.of()).contains(cible)) {
            throw new BusinessException("Transition interdite : " + depart + " -> " + cible);
        }

        if (cible == StatutCommande.EN_PREPARATION) {
            // Validation de la commande : le stock des ingrédients est consommé.
            // En cas de stock insuffisant, StockInsuffisantException annule toute la transaction.
            deduireStock(commande);
        } else if (cible == StatutCommande.ANNULEE) {
            controlerAnnulationPossible(commande);
            if (depart == StatutCommande.EN_PREPARATION) {
                restaurerStock(commande);
            }
        }

        commande.setStatut(cible);
        return mapper.toCommandeDto(commandeRepo.save(commande));
    }

    @Override
    public void retirer(Long id) {
        Commande commande = chargerCommande(id);
        if (commande.getStatut() != StatutCommande.EN_ATTENTE && commande.getStatut() != StatutCommande.ANNULEE) {
            throw new BusinessException("Seule une commande EN_ATTENTE ou ANNULEE peut être supprimée");
        }
        if (!livraisonRepo.findByCommandeId(id).isEmpty()) {
            throw new ConflictException("Cette commande possède une livraison associée");
        }
        commandeRepo.delete(commande);
    }

    // ------------------------------------------------------------------ méthodes internes

    /**
     * Remplace les lignes de la commande par celles demandées : les doublons de plat sont fusionnés,
     * le prix unitaire est figé depuis le plat et le montant total est recalculé.
     */
    private void remplacerLignes(Commande commande, List<LigneCommandeRequestDto> lignesDto) {
        if (lignesDto == null || lignesDto.isEmpty()) {
            throw new BusinessException("Une commande doit contenir au moins une ligne");
        }

        Map<Long, Integer> quantitesParPlat = new LinkedHashMap<>();
        for (LigneCommandeRequestDto l : lignesDto) {
            if (l == null || l.getPlatId() == null) {
                throw new BusinessException("L'identifiant du plat est obligatoire pour chaque ligne");
            }
            if (l.getQuantite() == null || l.getQuantite() < 1) {
                throw new BusinessException("La quantité doit être supérieure ou égale à 1");
            }
            quantitesParPlat.merge(l.getPlatId(), l.getQuantite(), Integer::sum);
        }

        List<LigneCommande> nouvelles = new ArrayList<>();
        double total = 0.0;
        for (Map.Entry<Long, Integer> e : quantitesParPlat.entrySet()) {
            Plat plat = platService.getPlat(e.getKey());
            if (!Boolean.TRUE.equals(plat.getDisponible())) {
                throw new BusinessException("Le plat '" + plat.getNom() + "' n'est pas disponible");
            }
            double prixUnitaire = plat.getPrix();
            double sousTotal = arrondir(prixUnitaire * e.getValue());

            nouvelles.add(LigneCommande.builder()
                    .commande(commande)
                    .plat(plat)
                    .quantite(e.getValue())
                    .prixUnitaire(prixUnitaire)
                    .sousTotal(sousTotal)
                    .build());
            total += sousTotal;
        }

        commande.getLignes().clear();
        commande.getLignes().addAll(nouvelles);
        commande.setMontantTotal(arrondir(total));
    }

    private void deduireStock(Commande commande) {
        for (LigneCommande ligne : commande.getLignes()) {
            platService.deduireStock(ligne.getPlat().getId(), ligne.getQuantite());
        }
    }

    /** Remet en stock les ingrédients consommés (d'après la recette actuelle des plats). */
    private void restaurerStock(Commande commande) {
        for (LigneCommande ligne : commande.getLignes()) {
            for (PlatIngredient pi : ligne.getPlat().getRecette()) {
                ingredientService.ajouterStock(pi.getIngredient().getId(),
                        pi.getQuantiteNecessaire() * ligne.getQuantite());
            }
        }
    }

    private void controlerAnnulationPossible(Commande commande) {
        if (commande.getType() == TypeCommande.LIVRAISON
                && livraisonRepo.existsByCommandeIdAndStatutIn(commande.getId(), LIVRAISONS_BLOQUANT_ANNULATION)) {
            throw new BusinessException("Impossible d'annuler : une livraison est déjà en cours ou effectuée");
        }
    }

    private Commande chargerCommande(Long id) {
        return commandeRepo.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Commande", "id", id));
    }

    private double arrondir(double valeur) {
        return Math.round(valeur * 100.0) / 100.0;
    }

    private boolean estVide(String chaine) {
        return chaine == null || chaine.trim().isEmpty();
    }
}
