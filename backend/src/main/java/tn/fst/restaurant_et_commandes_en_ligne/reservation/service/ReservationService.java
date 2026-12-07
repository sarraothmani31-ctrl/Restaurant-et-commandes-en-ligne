package tn.fst.restaurant_et_commandes_en_ligne.reservation.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ResourceNotFoundException;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.dto.ReservationRequest;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.dto.ReservationResponse;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.dto.TableRestaurantResponse;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.entity.Reservation;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.entity.StatutReservation;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.entity.TableRestaurant;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.repository.ReservationRepository;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.repository.TableRestaurantRepository;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.BusinessException;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ConflictException;

import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Objects;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional

public class ReservationService {
    private static final long DUREE_MINUTES = 120;   // durée d'une réservation (à valider avec l'équipe)

    private final ReservationRepository repo;
    private final TableRestaurantRepository tableRepo;
    private final TableRestaurantService tableService;


    public ReservationResponse creer(ReservationRequest req) {
        TableRestaurant table = tableService.trouver(req.tableId());
        verifierRegles(table, req.dateReservation(), req.heure(), req.nombrePersonnes(), null);
        Reservation r = Reservation.builder()
                .tableRestaurant(table)
                .dateReservation(req.dateReservation()).heure(req.heure())
                .nombrePersonnes(req.nombrePersonnes())
                .nomClient(req.nomClient()).telephoneClient(req.telephoneClient())
                .statut(StatutReservation.EN_ATTENTE).build();
        return toResponse(repo.save(r));
    }

    public ReservationResponse modifier(Long id, ReservationRequest req) {
        Reservation r = trouver(id);
        if (r.getStatut() != StatutReservation.EN_ATTENTE)
            throw new  BusinessException("Seule une réservation en attente peut être modifiée");
        TableRestaurant table = tableService.trouver(req.tableId());
        verifierRegles(table, req.dateReservation(), req.heure(), req.nombrePersonnes(), id);
        r.setTableRestaurant(table);
        r.setDateReservation(req.dateReservation());
        r.setHeure(req.heure());
        r.setNombrePersonnes(req.nombrePersonnes());
        r.setNomClient(req.nomClient());
        r.setTelephoneClient(req.telephoneClient());
        return toResponse(r);
    }

    public ReservationResponse annuler(Long id)  { return changerStatut(id, StatutReservation.ANNULEE); }
    public ReservationResponse terminer(Long id) { return changerStatut(id, StatutReservation.TERMINEE); }

    private ReservationResponse changerStatut(Long id, StatutReservation nouveau) {
        Reservation r = trouver(id);
        if (r.getStatut() != StatutReservation.EN_ATTENTE)
            throw new BusinessException("Transition impossible depuis le statut " + r.getStatut());
        r.setStatut(nouveau);
        return toResponse(r);
    }

    public void supprimer(Long id) { repo.delete(trouver(id)); }

    @Transactional(readOnly = true)
    public ReservationResponse getById(Long id) { return toResponse(trouver(id)); }

    @Transactional(readOnly = true)
    public List<ReservationResponse> lister() {
        return repo.findAll().stream().map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public List<ReservationResponse> parJour(LocalDate date) {
        return repo.findByDateReservationOrderByHeure(date).stream().map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public List<ReservationResponse> parStatut(StatutReservation statut) {
        return repo.findByStatut(statut).stream().map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public List<ReservationResponse> rechercherClient(String q) {
        return repo.findByNomClientContainingIgnoreCaseOrTelephoneClientContaining(q, q)
                .stream().map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public List<TableRestaurantResponse> tablesDisponibles(LocalDate date, LocalTime heure, int personnes) {
        Set<Long> occupees = repo.findByDateReservationAndStatut(date, StatutReservation.EN_ATTENTE)
                .stream()
                .filter(r -> enConflit(r.getHeure(), heure))
                .map(r -> r.getTableRestaurant().getId())
                .collect(Collectors.toSet());
        return tableRepo.findByActiveTrueAndCapaciteGreaterThanEqual(personnes).stream()
                .filter(t -> !occupees.contains(t.getId()))
                .map(tableService::toResponse).toList();
    }

    private void verifierRegles(TableRestaurant table, LocalDate date, LocalTime heure,
                                int personnes, Long idIgnore) {
        if (!table.getActive())
            throw new  BusinessException("La table " + table.getNumero() + " est désactivée");
        if (personnes > table.getCapacite())
            throw new  BusinessException("Capacité dépassée : " + table.getCapacite() + " places maximum");
        boolean conflit = repo.findByTableRestaurantIdAndDateReservationAndStatut(
                        table.getId(), date, StatutReservation.EN_ATTENTE).stream()
                .filter(r -> !Objects.equals(r.getId(), idIgnore))
                .anyMatch(r -> enConflit(r.getHeure(), heure));
        if (conflit)
            throw new ConflictException("La table " + table.getNumero() + " est déjà réservée sur ce créneau");
    }

    private boolean enConflit(LocalTime existante, LocalTime demandee) {
        return Math.abs(Duration.between(existante, demandee).toMinutes()) < DUREE_MINUTES;
    }

    private Reservation trouver(Long id) {
        return repo.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Réservation introuvable : " + id));
    }

    private ReservationResponse toResponse(Reservation r) {
        return new ReservationResponse(r.getId(), r.getTableRestaurant().getId(),
                r.getTableRestaurant().getNumero(), r.getDateReservation(), r.getHeure(),
                r.getNombrePersonnes(), r.getStatut(), r.getNomClient(), r.getTelephoneClient());
    }
}