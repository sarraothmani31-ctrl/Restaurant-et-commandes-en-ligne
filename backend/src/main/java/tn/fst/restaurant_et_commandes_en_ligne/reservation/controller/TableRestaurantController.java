package tn.fst.restaurant_et_commandes_en_ligne.reservation.controller;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.dto.TableRestaurantRequest;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.dto.TableRestaurantResponse;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.service.ReservationService;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.service.TableRestaurantService;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

@RestController
@RequestMapping("/api/tables")
@RequiredArgsConstructor
public class TableRestaurantController {
    private final TableRestaurantService service;
    private final ReservationService reservationService;

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public TableRestaurantResponse creer(@Valid @RequestBody TableRestaurantRequest req) {
        return service.creer(req);
    }

    @GetMapping
    public List<TableRestaurantResponse> lister() { return service.lister(); }

    @GetMapping("/{id}")
    public TableRestaurantResponse getById(@PathVariable Long id) { return service.getById(id); }

    @PutMapping("/{id}")
    public TableRestaurantResponse modifier(@PathVariable Long id,
                                            @Valid @RequestBody TableRestaurantRequest req) {
        return service.modifier(id, req);
    }

    @PatchMapping("/{id}/etat")
    public TableRestaurantResponse changerEtat(@PathVariable Long id, @RequestParam boolean active) {
        return service.changerEtat(id, active);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void supprimer(@PathVariable Long id) { service.supprimer(id); }

    @GetMapping("/disponibles")
    public List<TableRestaurantResponse> disponibles(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime heure,
            @RequestParam int personnes) {
        return reservationService.tablesDisponibles(date, heure, personnes);
    }
}