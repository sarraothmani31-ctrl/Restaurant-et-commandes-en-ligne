package tn.fst.restaurant_et_commandes_en_ligne.commande.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.LigneCommande;

import java.util.List;

@Repository
public interface LigneCommandeRepository extends JpaRepository<LigneCommande, Long> {

    List<LigneCommande> findByCommandeId(Long commandeId);

    List<LigneCommande> findByPlatId(Long platId);
}
