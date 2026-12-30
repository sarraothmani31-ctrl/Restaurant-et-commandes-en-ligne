package tn.fst.restaurant_et_commandes_en_ligne.statistique.repository;

import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.Repository;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.LigneCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutCommande;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.PlatVendu;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.ResumeVentes;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.VenteCategorie;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.VenteJour;

import org.springframework.data.domain.Pageable;
import java.time.LocalDateTime;
import java.util.List;

public interface StatistiqueRepository extends Repository<LigneCommande, Long> {

    @Query("""
        select new tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.ResumeVentes(
            count(distinct c.id), sum((l.prixUnitaire * l.quantite)))
        from LigneCommande l join l.commande c
        where c.dateCommande >= :debut and c.dateCommande < :fin
          and c.statut <> :exclu
        """)
    ResumeVentes resume(LocalDateTime debut, LocalDateTime fin, StatutCommande exclu);

    @Query("""
        select new tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.PlatVendu(
            p.id, p.nom, sum(l.quantite), sum((l.prixUnitaire * l.quantite)))
        from LigneCommande l join l.commande c join l.plat p
        where c.dateCommande >= :debut and c.dateCommande < :fin
          and c.statut <> :exclu
        group by p.id, p.nom
        order by sum(l.quantite) desc
        """)
    List<PlatVendu> topPlats(LocalDateTime debut, LocalDateTime fin,
                             StatutCommande exclu, Pageable pageable);

    @Query("""
        select new tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.VenteCategorie(
            cat.nom, sum(l.quantite), sum((l.prixUnitaire * l.quantite)))
        from LigneCommande l join l.commande c join l.plat p join p.categorie cat
        where c.dateCommande >= :debut and c.dateCommande < :fin
          and c.statut <> :exclu
        group by cat.id, cat.nom
        order by sum(l.quantite * l.prixUnitaire) desc
        """)
    List<VenteCategorie> parCategorie(LocalDateTime debut, LocalDateTime fin,
                                      StatutCommande exclu);

    @Query("""
        select new tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.VenteJour(
            cast(c.dateCommande as LocalDate),
            count(distinct c.id), sum(l.quantite * l.prixUnitaire))
        from LigneCommande l join l.commande c
        where c.dateCommande >= :debut and c.dateCommande < :fin
          and c.statut <> :exclu
        group by cast(c.dateCommande as LocalDate)
        order by cast(c.dateCommande as LocalDate)
        """)
    List<VenteJour> parJour(LocalDateTime debut, LocalDateTime fin, StatutCommande exclu);
}