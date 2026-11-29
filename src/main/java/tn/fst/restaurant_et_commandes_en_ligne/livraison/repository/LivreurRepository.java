package tn.fst.restaurant_et_commandes_en_ligne.livraison.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.entity.Livreur;

import java.util.List;

@Repository
public interface LivreurRepository extends JpaRepository<Livreur, Long> {

    boolean existsByTelephone(String telephone);

    boolean existsByTelephoneAndIdNot(String telephone, Long id);

    List<Livreur> findByDisponible(Boolean disponible);
}
