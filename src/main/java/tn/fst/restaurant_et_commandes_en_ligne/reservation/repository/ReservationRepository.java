package tn.fst.restaurant_et_commandes_en_ligne.reservation.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.entity.Reservation;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.entity.StatutReservation;

import java.time.LocalDate;
import java.util.List;

public interface ReservationRepository extends JpaRepository<Reservation, Long> {
    List<Reservation> findByDateReservationOrderByHeure(LocalDate date);
    List<Reservation> findByStatut(StatutReservation statut);
    List<Reservation> findByDateReservationAndStatut(LocalDate date, StatutReservation statut);
    List<Reservation> findByTableRestaurantIdAndDateReservationAndStatut(
            Long tableId, LocalDate date, StatutReservation statut);
    List<Reservation> findByNomClientContainingIgnoreCaseOrTelephoneClientContaining(String nom, String tel);
    boolean existsByTableRestaurantId(Long tableId);
}