package tn.fst.restaurant_et_commandes_en_ligne.carte.repository;

import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.Categorie;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategorieRepository extends JpaRepository<Categorie, Long> {
}
