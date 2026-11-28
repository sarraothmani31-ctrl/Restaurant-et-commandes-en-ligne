package tn.fst.restaurant_et_commandes_en_ligne.livraison.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutLivraison;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.entity.Livraison;

import java.util.Collection;
import java.util.List;

@Repository
public interface LivraisonRepository extends JpaRepository<Livraison, Long> {

    List<Livraison> findByStatut(StatutLivraison statut);

    List<Livraison> findByLivreurId(Long livreurId);

    List<Livraison> findByLivreurIdAndStatut(Long livreurId, StatutLivraison statut);

    List<Livraison> findByCommandeId(Long commandeId);

    boolean existsByCommandeIdAndStatutIn(Long commandeId, Collection<StatutLivraison> statuts);

    boolean existsByLivreurId(Long livreurId);

    boolean existsByLivreurIdAndStatut(Long livreurId, StatutLivraison statut);
}
