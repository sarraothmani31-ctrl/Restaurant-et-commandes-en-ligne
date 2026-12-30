package tn.fst.restaurant_et_commandes_en_ligne.statistique.service;

import org.springframework.transaction.annotation.Transactional;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutCommande;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.PlatVendu;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.ResumeVentes;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.VenteCategorie;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.VenteJour;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.repository.StatistiqueRepository;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Service
@Transactional(readOnly = true)
public class StatistiqueService {

    private static final StatutCommande EXCLU = StatutCommande.ANNULEE;
    private final StatistiqueRepository repo;

    public StatistiqueService(StatistiqueRepository repo) {
        this.repo = repo;
    }

    public ResumeVentes resume(LocalDate debut, LocalDate fin) {
        ResumeVentes r = repo.resume(debut.atStartOfDay(), lendemain(fin), EXCLU);
        Double ca = r.chiffreAffaires() == null ? 0.0 : r.chiffreAffaires();
        return new ResumeVentes(r.nombreCommandes(), ca);
    }

    public List<PlatVendu> topPlats(LocalDate debut, LocalDate fin, int limite) {
        return repo.topPlats(debut.atStartOfDay(), lendemain(fin), EXCLU,
                PageRequest.of(0, limite));
    }

    public List<VenteCategorie> parCategorie(LocalDate debut, LocalDate fin) {
        return repo.parCategorie(debut.atStartOfDay(), lendemain(fin), EXCLU);
    }

    public List<VenteJour> parJour(LocalDate debut, LocalDate fin) {
        return repo.parJour(debut.atStartOfDay(), lendemain(fin), EXCLU);
    }

    private LocalDateTime lendemain(LocalDate fin) {
        return fin.plusDays(1).atStartOfDay();
    }
}
