package tn.fst.restaurant_et_commandes_en_ligne.commande.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.*;
import tn.fst.restaurant_et_commandes_en_ligne.commande.service.CommandeService;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.TypeCommande;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/commandes")
@RequiredArgsConstructor
public class CommandeController {

    private final CommandeService commandeService;

    @PostMapping
    public ResponseEntity<CommandeResponseDto> creer(@Valid @RequestBody CommandeRequestDto requete) {
        return ResponseEntity.status(HttpStatus.CREATED).body(commandeService.creer(requete));
    }

    @GetMapping
    public ResponseEntity<List<CommandeResponseDto>> rechercher(
            @RequestParam(required = false) StatutCommande statut,
            @RequestParam(required = false) TypeCommande type,
            @RequestParam(required = false) String client,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return ResponseEntity.ok(commandeService.consulterTout(statut, type, client, date));
    }

    @GetMapping("/client/{telephone}")
    public ResponseEntity<List<CommandeResponseDto>> parTelephone(@PathVariable String telephone) {
        return ResponseEntity.ok(commandeService.consulterParTelephone(telephone));
    }

    @GetMapping("/plat/{platId}")
    public ResponseEntity<List<CommandeResponseDto>> parPlat(@PathVariable Long platId) {
        return ResponseEntity.ok(commandeService.consulterParPlat(platId));
    }

    @GetMapping("/{id}")
    public ResponseEntity<CommandeResponseDto> obtenir(@PathVariable Long id) {
        return ResponseEntity.ok(commandeService.consulterParId(id));
    }

    @GetMapping("/{id}/lignes")
    public ResponseEntity<List<LigneCommandeResponseDto>> lignes(@PathVariable Long id) {
        return ResponseEntity.ok(commandeService.consulterLignes(id));
    }

    @PutMapping("/{id}")
    public ResponseEntity<CommandeResponseDto> modifier(
            @PathVariable Long id,
            @Valid @RequestBody CommandeUpdateDto miseAJour) {
        return ResponseEntity.ok(commandeService.modifierInformations(id, miseAJour));
    }

    @PatchMapping("/{id}/statut")
    public ResponseEntity<CommandeResponseDto> changerStatut(
            @PathVariable Long id,
            @Valid @RequestBody StatutCommandeUpdateDto requete) {
        return ResponseEntity.ok(commandeService.evoluerStatut(id, requete.getStatut()));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> supprimer(@PathVariable Long id) {
        commandeService.retirer(id);
        return ResponseEntity.noContent().build();
    }
}
