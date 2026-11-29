package tn.fst.restaurant_et_commandes_en_ligne.carte.repository;

import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.Plat;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface PlatRepository extends JpaRepository<Plat, Long> {

    List<Plat> findByCategorieId(Long categorieId);

    List<Plat> findByDisponibleTrue();

    List<Plat> findByNomContainingIgnoreCase(String nom);

    @Query("SELECT p FROM Plat p WHERE p.prix BETWEEN :min AND :max ORDER BY p.prix")
    List<Plat> findByPrixEntre(@Param("min") double min, @Param("max") double max);

    @Query("SELECT DISTINCT pi.plat FROM PlatIngredient pi WHERE pi.ingredient.id = :ingredientId")
    List<Plat> findByIngredient(@Param("ingredientId") Long ingredientId);
}

