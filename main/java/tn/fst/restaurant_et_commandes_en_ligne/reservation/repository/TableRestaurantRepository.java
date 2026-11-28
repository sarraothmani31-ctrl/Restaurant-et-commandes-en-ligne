package tn.fst.restaurant_et_commandes_en_ligne.reservation.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.entity.TableRestaurant;

import java.util.List;

public interface TableRestaurantRepository extends JpaRepository<TableRestaurant, Long> {
    boolean existsByNumero(Integer numero);
    List<TableRestaurant> findByActiveTrueAndCapaciteGreaterThanEqual(Integer capacite);
}