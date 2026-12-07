package tn.fst.restaurant_et_commandes_en_ligne.livraison.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutLivraison;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivraisonResponseDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivreurRequestDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivreurResponseDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.service.LivraisonService;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.service.LivreurService;

import java.util.List;

@RestController
@RequestMapping("/api/livreurs")
@RequiredArgsConstructor
public class LivreurController {

    private final LivreurService livreurService;
    private final LivraisonService livraisonService;

    @PostMapping
    public ResponseEntity<LivreurResponseDto> enregistrer(@RequestBody LivreurRequestDto requete) {
        return ResponseEntity.status(HttpStatus.CREATED).body(livreurService.enregistrerLivreur(requete));
    }

    @GetMapping
    public ResponseEntity<List<LivreurResponseDto>> lister(
            @RequestParam(required = false) Boolean disponible) {
        return ResponseEntity.ok(livreurService.listerLivreurs(disponible));
    }

    @GetMapping("/disponibles")
    public ResponseEntity<List<LivreurResponseDto>> listerDisponibles() {
        return ResponseEntity.ok(livreurService.listerLivreurs(Boolean.TRUE));
    }

    @GetMapping("/{id}")
    public ResponseEntity<LivreurResponseDto> obtenir(@PathVariable Long id) {
        return ResponseEntity.ok(livreurService.obtenirLivreur(id));
    }

    @GetMapping("/{id}/livraisons")
    public ResponseEntity<List<LivraisonResponseDto>> listerLivraisons(
            @PathVariable Long id,
            @RequestParam(required = false) StatutLivraison statut) {
        return ResponseEntity.ok(livraisonService.consulterParLivreur(id, statut));
    }

    @PutMapping("/{id}")
    public ResponseEntity<LivreurResponseDto> modifier(
            @PathVariable Long id,
            @RequestBody LivreurRequestDto requete) {
        return ResponseEntity.ok(livreurService.modifierLivreur(id, requete));
    }

    @PatchMapping("/{id}/disponibilite")
    public ResponseEntity<LivreurResponseDto> changerDisponibilite(
            @PathVariable Long id,
            @RequestParam Boolean disponible) {
        return ResponseEntity.ok(livreurService.changerDisponibilite(id, disponible));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> supprimer(@PathVariable Long id) {
        livreurService.supprimerLivreur(id);
        return ResponseEntity.noContent().build();
    }
}
