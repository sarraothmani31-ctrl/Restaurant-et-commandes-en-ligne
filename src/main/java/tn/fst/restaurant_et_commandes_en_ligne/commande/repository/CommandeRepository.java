package tn.fst.restaurant_et_commandes_en_ligne.commande.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.Commande;

@Repository
public interface CommandeRepository extends JpaRepository<Commande, Long> {
}
