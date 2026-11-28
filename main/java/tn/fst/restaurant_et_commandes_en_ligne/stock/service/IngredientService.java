package tn.fst.restaurant_et_commandes_en_ligne.stock.service;



import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ResourceNotFoundException;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.StockInsuffisantException;
import tn.fst.restaurant_et_commandes_en_ligne.stock.entity.Ingredient;
import tn.fst.restaurant_et_commandes_en_ligne.stock.repository.IngredientRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class IngredientService {

    private final IngredientRepository repo;

    public List<Ingredient> findAll() {
        return repo.findAll();
    }

    public Ingredient findById(Long id) {
        return repo.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Ingrédient " + id + " introuvable"));
    }

    public Ingredient create(Ingredient i) {
        return repo.save(i);
    }

    public Ingredient update(Long id, Ingredient data) {
        Ingredient i = findById(id);
        i.setNom(data.getNom());
        i.setUnite(data.getUnite());
        i.setQuantiteStock(data.getQuantiteStock());
        i.setSeuilAlerte(data.getSeuilAlerte());
        return repo.save(i);
    }

    public void delete(Long id) {
        repo.delete(findById(id));
    }

    public List<Ingredient> findEnAlerte() {
        return repo.findEnAlerte();
    }

    @Transactional
    public Ingredient ajouterStock(Long id, double quantite) {
        Ingredient i = findById(id);
        i.setQuantiteStock(i.getQuantiteStock() + quantite);
        return i;
    }

    @Transactional
    public void deduire(Long id, double quantite) {
        Ingredient i = findById(id);
        if (i.getQuantiteStock() < quantite) {
            throw new StockInsuffisantException("Stock insuffisant pour " + i.getNom());
        }
        i.setQuantiteStock(i.getQuantiteStock() - quantite);
    }
}
