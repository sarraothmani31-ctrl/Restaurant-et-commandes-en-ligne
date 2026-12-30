package tn.fst.restaurant_et_commandes_en_ligne.statistique.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.PlatVendu;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.ResumeVentes;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.VenteCategorie;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.dto.VenteJour;
import tn.fst.restaurant_et_commandes_en_ligne.statistique.service.StatistiqueService;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/statistiques")
public class StatistiqueController {

    private final StatistiqueService service;

    public StatistiqueController(StatistiqueService service) {
        this.service = service;
    }

    @GetMapping("/resume")
    public ResumeVentes resume(@RequestParam LocalDate debut, @RequestParam LocalDate fin) {
        return service.resume(debut, fin);
    }

    @GetMapping("/top-plats")
    public List<PlatVendu> topPlats(@RequestParam LocalDate debut, @RequestParam LocalDate fin,
                                    @RequestParam(defaultValue = "5") int limite) {
        return service.topPlats(debut, fin, limite);
    }

    @GetMapping("/categories")
    public List<VenteCategorie> categories(@RequestParam LocalDate debut,
                                           @RequestParam LocalDate fin) {
        return service.parCategorie(debut, fin);
    }

    @GetMapping("/par-jour")
    public List<VenteJour> parJour(@RequestParam LocalDate debut, @RequestParam LocalDate fin) {
        return service.parJour(debut, fin);
    }
}
