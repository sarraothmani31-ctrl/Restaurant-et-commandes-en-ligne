package tn.fst.restaurant_et_commandes_en_ligne.commande.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.Commande;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.TypeCommande;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface CommandeRepository extends JpaRepository<Commande, Long> {

    List<Commande> findAllByOrderByDateCommandeDesc();

    List<Commande> findByStatutOrderByDateCommandeDesc(StatutCommande statut);

    List<Commande> findByTypeOrderByDateCommandeDesc(TypeCommande type);

    List<Commande> findByStatutAndTypeOrderByDateCommandeDesc(StatutCommande statut, TypeCommande type);

    List<Commande> findByTelephoneClientOrderByDateCommandeDesc(String telephoneClient);

    List<Commande> findByDateCommandeBetweenOrderByDateCommandeDesc(LocalDateTime debut, LocalDateTime fin);
}
