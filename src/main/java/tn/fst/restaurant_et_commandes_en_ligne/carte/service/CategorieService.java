package tn.fst.restaurant_et_commandes_en_ligne.carte.service;

import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.Categorie;
import tn.fst.restaurant_et_commandes_en_ligne.carte.repository.CategorieRepository;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ResourceNotFoundException;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CategorieService {

    private final CategorieRepository repo;

    public List<Categorie> findAll() {
        return repo.findAll();
    }

    public Categorie findById(Long id) {
        return repo.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Catégorie " + id + " introuvable"));
    }

    public Categorie create(Categorie c) {
        return repo.save(c);
    }

    public Categorie update(Long id, Categorie data) {
        Categorie c = findById(id);
        c.setNom(data.getNom());
        c.setDescription(data.getDescription());
        return repo.save(c);
    }

    public void delete(Long id) {
        repo.delete(findById(id));
    }
}
