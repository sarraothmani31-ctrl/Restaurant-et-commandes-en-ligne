package tn.fst.restaurant_et_commandes_en_ligne.stock.repository;

import tn.fst.restaurant_et_commandes_en_ligne.stock.entity.Ingredient;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface IngredientRepository extends JpaRepository<Ingredient, Long> {

    @Query("SELECT i FROM Ingredient i WHERE i.quantiteStock <= i.seuilAlerte")
    List<Ingredient> findEnAlerte();
}
