package tn.fst.restaurant_et_commandes_en_ligne.carte.controller;

import tn.fst.restaurant_et_commandes_en_ligne.carte.dto.PlatRequest;
import tn.fst.restaurant_et_commandes_en_ligne.carte.dto.PlatResponse;
import tn.fst.restaurant_et_commandes_en_ligne.carte.service.PlatService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/plats")
@RequiredArgsConstructor
public class PlatController {

    private final PlatService service;

    @GetMapping
    public List<PlatResponse> all() {
        return service.findAll();
    }

    @GetMapping("/{id}")
    public PlatResponse one(@PathVariable Long id) {
        return service.findById(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public PlatResponse create(@Valid @RequestBody PlatRequest req) {
        return service.create(req);
    }

    @PutMapping("/{id}")
    public PlatResponse update(@PathVariable Long id, @Valid @RequestBody PlatRequest req) {
        return service.update(id, req);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable Long id) {
        service.delete(id);
    }

    @GetMapping("/categorie/{categorieId}")
    public List<PlatResponse> parCategorie(@PathVariable Long categorieId) {
        return service.parCategorie(categorieId);
    }

    @GetMapping("/disponibles")
    public List<PlatResponse> disponibles() {
        return service.disponibles();
    }

    @GetMapping("/recherche")
    public List<PlatResponse> recherche(@RequestParam String nom) {
        return service.recherche(nom);
    }

    @GetMapping("/prix")
    public List<PlatResponse> parPrix(@RequestParam double min, @RequestParam double max) {
        return service.parPrix(min, max);
    }

    @GetMapping("/ingredient/{ingredientId}")
    public List<PlatResponse> parIngredient(@PathVariable Long ingredientId) {
        return service.parIngredient(ingredientId);
    }
}
