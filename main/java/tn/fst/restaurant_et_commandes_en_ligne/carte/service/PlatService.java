package tn.fst.restaurant_et_commandes_en_ligne.carte.service;

import tn.fst.restaurant_et_commandes_en_ligne.carte.dto.PlatRequest;
import tn.fst.restaurant_et_commandes_en_ligne.carte.dto.PlatRequest;
import tn.fst.restaurant_et_commandes_en_ligne.carte.dto.PlatResponse;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.Plat;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.PlatIngredient;
import tn.fst.restaurant_et_commandes_en_ligne.carte.repository.CategorieRepository;
import tn.fst.restaurant_et_commandes_en_ligne.carte.repository.PlatRepository;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ResourceNotFoundException;
import tn.fst.restaurant_et_commandes_en_ligne.stock.service.IngredientService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import tn.fst.restaurant_et_commandes_en_ligne.carte.dto.PlatRequest;
import tn.fst.restaurant_et_commandes_en_ligne.carte.dto.PlatResponse;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.Plat;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.PlatIngredient;
import tn.fst.restaurant_et_commandes_en_ligne.carte.repository.CategorieRepository;
import tn.fst.restaurant_et_commandes_en_ligne.carte.repository.PlatRepository;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ResourceNotFoundException;
import tn.fst.restaurant_et_commandes_en_ligne.stock.service.IngredientService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import tn.fst.restaurant_et_commandes_en_ligne.carte.dto.PlatRequest;
import tn.fst.restaurant_et_commandes_en_ligne.carte.dto.PlatResponse;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.Plat;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.PlatIngredient;
import tn.fst.restaurant_et_commandes_en_ligne.carte.repository.CategorieRepository;
import tn.fst.restaurant_et_commandes_en_ligne.carte.repository.PlatRepository;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ResourceNotFoundException;
import tn.fst.restaurant_et_commandes_en_ligne.stock.service.IngredientService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class PlatService {

    private final PlatRepository platRepo;
    private final CategorieRepository categorieRepo;
    private final IngredientService ingredientService;

    @Transactional(readOnly = true)
    public List<PlatResponse> findAll() {
        return toResponses(platRepo.findAll());
    }

    @Transactional(readOnly = true)
    public PlatResponse findById(Long id) {
        return toResponse(getPlat(id));
    }

    @Transactional
    public PlatResponse create(PlatRequest req) {
        Plat p = new Plat();
        apply(p, req);
        return toResponse(platRepo.save(p));
    }

    @Transactional
    public PlatResponse update(Long id, PlatRequest req) {
        Plat p = getPlat(id);
        apply(p, req);
        return toResponse(platRepo.save(p));
    }

    public void delete(Long id) {
        platRepo.delete(getPlat(id));
    }

    @Transactional(readOnly = true)
    public List<PlatResponse> parCategorie(Long categorieId) {
        return toResponses(platRepo.findByCategorieId(categorieId));
    }

    @Transactional(readOnly = true)
    public List<PlatResponse> disponibles() {
        return toResponses(platRepo.findByDisponibleTrue());
    }

    @Transactional(readOnly = true)
    public List<PlatResponse> recherche(String nom) {
        return toResponses(platRepo.findByNomContainingIgnoreCase(nom));
    }

    @Transactional(readOnly = true)
    public List<PlatResponse> parPrix(double min, double max) {
        return toResponses(platRepo.findByPrixEntre(min, max));
    }

    @Transactional(readOnly = true)
    public List<PlatResponse> parIngredient(Long ingredientId) {
        return toResponses(platRepo.findByIngredient(ingredientId));
    }

    /** Appelée par le module commande (M3) quand une commande est validée. */
    @Transactional
    public void deduireStock(Long platId, int quantitePlats) {
        Plat plat = getPlat(platId);
        for (PlatIngredient pi : plat.getRecette()) {
            ingredientService.deduire(pi.getIngredient().getId(),
                    pi.getQuantiteNecessaire() * quantitePlats);
        }
    }

    public Plat getPlat(Long id) {
        return platRepo.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Plat " + id + " introuvable"));
    }

    private void apply(Plat p, PlatRequest req) {
        p.setNom(req.nom());
        p.setDescription(req.description());
        p.setPrix(req.prix());
        p.setDisponible(req.disponible() == null || req.disponible());
        p.setCategorie(categorieRepo.findById(req.categorieId())
                .orElseThrow(() -> new ResourceNotFoundException("Catégorie " + req.categorieId() + " introuvable")));

        p.getRecette().clear();
        if (req.recette() != null) {
            for (PlatRequest.LigneRecette l : req.recette()) {
                PlatIngredient pi = new PlatIngredient();
                pi.setPlat(p);
                pi.setIngredient(ingredientService.findById(l.ingredientId()));
                pi.setQuantiteNecessaire(l.quantiteNecessaire());
                p.getRecette().add(pi);
            }
        }
    }

    private List<PlatResponse> toResponses(List<Plat> plats) {
        return plats.stream().map(this::toResponse).toList();
    }

    private PlatResponse toResponse(Plat p) {
        List<PlatResponse.LigneRecetteResponse> recette = p.getRecette().stream()
                .map(pi -> new PlatResponse.LigneRecetteResponse(
                        pi.getIngredient().getId(),
                        pi.getIngredient().getNom(),
                        pi.getIngredient().getUnite(),
                        pi.getQuantiteNecessaire()))
                .toList();
        return new PlatResponse(p.getId(), p.getNom(), p.getDescription(), p.getPrix(),
                p.getDisponible(), p.getCategorie().getId(), p.getCategorie().getNom(), recette);
    }
}
