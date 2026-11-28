package tn.fst.restaurant_et_commandes_en_ligne.reservation.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.BadRequestException;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ResourceNotFoundException;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.dto.TableRestaurantRequest;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.dto.TableRestaurantResponse;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.entity.TableRestaurant;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.repository.ReservationRepository;
import tn.fst.restaurant_et_commandes_en_ligne.reservation.repository.TableRestaurantRepository;

import java.util.List;

@Service
@RequiredArgsConstructor
@Transactional
public class TableRestaurantService {
   private final TableRestaurantRepository repo;
   private final ReservationRepository reservationRepo;

   public TableRestaurantResponse creer(TableRestaurantRequest req) {
      if (repo.existsByNumero(req.numero()))
         throw new BadRequestException("Le numéro de table existe déjà : " + req.numero());
      TableRestaurant t = TableRestaurant.builder()
              .numero(req.numero()).capacite(req.capacite())
              .active(req.active() == null || req.active()).build();
      return toResponse(repo.save(t));
   }

   @Transactional(readOnly = true)
   public List<TableRestaurantResponse> lister() {
      return repo.findAll().stream().map(this::toResponse).toList();
   }

   @Transactional(readOnly = true)
   public TableRestaurantResponse getById(Long id) { return toResponse(trouver(id)); }

   public TableRestaurantResponse modifier(Long id, TableRestaurantRequest req) {
      TableRestaurant t = trouver(id);
      if (!t.getNumero().equals(req.numero()) && repo.existsByNumero(req.numero()))
         throw new BadRequestException("Le numéro de table existe déjà : " + req.numero());
      t.setNumero(req.numero());
      t.setCapacite(req.capacite());
      if (req.active() != null) t.setActive(req.active());
      return toResponse(t);
   }

   public TableRestaurantResponse changerEtat(Long id, boolean active) {
      TableRestaurant t = trouver(id);
      t.setActive(active);
      return toResponse(t);
   }

   public void supprimer(Long id) {
      TableRestaurant t = trouver(id);
      if (reservationRepo.existsByTableRestaurantId(id))
         throw new BadRequestException("Table liée à des réservations : désactivez-la plutôt");
      repo.delete(t);
   }

   public TableRestaurant trouver(Long id) {
      return repo.findById(id)
              .orElseThrow(() -> new ResourceNotFoundException("Table introuvable : " + id));
   }

   public TableRestaurantResponse toResponse(TableRestaurant t) {
      return new TableRestaurantResponse(t.getId(), t.getNumero(), t.getCapacite(), t.getActive());
   }
}