package tn.fst.restaurant_et_commandes_en_ligne.reservation.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.dto.ReservationRequest;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.dto.ReservationResponse;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.entity.StatutReservation;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.service.ReservationService;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/reservation")
@RequiredArgsConstructor
public class ReservationController {
    private final ReservationService service;

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public ReservationResponse creer (@Valid @RequestBody ReservationRequest req){return service.creer(req);}

    @GetMapping
    public List<ReservationResponse> lister() {return service.lister();}

    @GetMapping("/{id}")
    public ReservationResponse getById(@PathVariable Long id){return service.getById(id);}

    @PutMapping("/{id}")
    public ReservationResponse modifier(@PathVariable Long id, @Valid @RequestBody ReservationRequest req) {
        return service.modifier(id, req);
    }

    @PatchMapping("/{id}/annuler")
    public ReservationResponse annuler(@PathVariable Long id) { return service.annuler(id); }

    @PatchMapping("/{id}/terminer")
    public ReservationResponse terminer(@PathVariable Long id) { return service.terminer(id); }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void supprimer(@PathVariable Long id) { service.supprimer(id); }

    @GetMapping("/jour")
    public List<ReservationResponse> parJour(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return service.parJour(date);
    }

    @GetMapping("/statut/{statut}")
    public List<ReservationResponse> parStatut(@PathVariable StatutReservation statut) {
        return service.parStatut(statut);
    }

    @GetMapping("/recherche")
    public List<ReservationResponse> rechercher(@RequestParam String q) {
        return service.rechercherClient(q);
    }


}
