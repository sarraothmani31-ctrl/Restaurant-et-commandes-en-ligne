package tn.fst.restaurant_et_commandes_en_ligne.stock.controller;

import tn.fst.restaurant_et_commandes_en_ligne.stock.entity.Ingredient;
import tn.fst.restaurant_et_commandes_en_ligne.stock.service.IngredientService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/ingredients")
@RequiredArgsConstructor
public class IngredientController {

    private final IngredientService service;

    @GetMapping
    public List<Ingredient> all() {
        return service.findAll();
    }

    @GetMapping("/{id}")
    public Ingredient one(@PathVariable Long id) {
        return service.findById(id);
    }

    @GetMapping("/alertes")
    public List<Ingredient> alertes() {
        return service.findEnAlerte();
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Ingredient create(@Valid @RequestBody Ingredient i) {
        return service.create(i);
    }

    @PutMapping("/{id}")
    public Ingredient update(@PathVariable Long id, @Valid @RequestBody Ingredient i) {
        return service.update(id, i);
    }

    @PatchMapping("/{id}/ajouter-stock")
    public Ingredient ajouterStock(@PathVariable Long id, @RequestParam double quantite) {
        return service.ajouterStock(id, quantite);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable Long id) {
        service.delete(id);
    }
}

