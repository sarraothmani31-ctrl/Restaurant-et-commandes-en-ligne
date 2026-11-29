package tn.fst.restaurant_et_commandes_en_ligne.livraison.controller;

import java.util.List;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutLivraison;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.*;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.service.LivraisonService;

@RestController
@RequestMapping("/api/livraisons")
@RequiredArgsConstructor
public class LivraisonController {

    private final LivraisonService livraisonService;

    @PostMapping
    public ResponseEntity<LivraisonResponseDto> planifier(@RequestBody LivraisonRequestDto requete) {
        return ResponseEntity.status(HttpStatus.CREATED).body(livraisonService.planifier(requete));
    }

    @GetMapping
    public ResponseEntity<List<LivraisonResponseDto>> rechercher(
            @RequestParam(required = false) StatutLivraison statut,
            @RequestParam(required = false) Long livreurId,
            @RequestParam(required = false) Long commandeId) {
        return ResponseEntity.ok(livraisonService.consulterTout(statut, livreurId, commandeId));
    }

    @GetMapping("/a-affecter")
    public ResponseEntity<List<LivraisonResponseDto>> listerAAffecter() {
        return ResponseEntity.ok(livraisonService.consulterTout(StatutLivraison.A_AFFECTER, null, null));
    }

    @GetMapping("/{id}")
    public ResponseEntity<LivraisonResponseDto> obtenir(@PathVariable Long id) {
        return ResponseEntity.ok(livraisonService.consulterParId(id));
    }

    @PutMapping("/{id}")
    public ResponseEntity<LivraisonResponseDto> modifier(
            @PathVariable Long id,
            @RequestBody LivraisonUpdateDto miseAJour) {
        return ResponseEntity.ok(livraisonService.modifierInformations(id, miseAJour));
    }

    @PatchMapping("/{id}/affecter")
    public ResponseEntity<LivraisonResponseDto> affecterLivreur(
            @PathVariable Long id,
            @RequestBody AffecterLivreurRequestDto requete) {
        Long livreurId = requete != null ? requete.getLivreurId() : null;
        return ResponseEntity.ok(livraisonService.affecter(id, livreurId));
    }

    @PatchMapping("/{id}/statut")
    public ResponseEntity<LivraisonResponseDto> changerStatut(
            @PathVariable Long id,
            @RequestBody StatutLivraisonUpdateDto requete) {
        StatutLivraison statut = requete != null ? requete.getStatut() : null;
        return ResponseEntity.ok(livraisonService.evoluerStatut(id, statut));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> supprimer(@PathVariable Long id) {
        livraisonService.retirer(id);
        return ResponseEntity.noContent().build();
    }
}
