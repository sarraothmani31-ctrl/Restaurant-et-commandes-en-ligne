package tn.fst.restaurant_et_commandes_en_ligne.reservation.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDate;
import java.time.LocalTime;

@Entity
@Getter @Setter
@AllArgsConstructor
@NoArgsConstructor
@Table(name="reservation")
@Builder
public class Reservation {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    LocalDate dateReservation;

    @Column(nullable = false)
    LocalTime heure;

    @Column(nullable = false)
    Integer nombrePersonnes;


    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    StatutReservation statut ;

    @Column(nullable = false)
    private String nomClient;

    @Column(nullable = false)
    private  String telephoneClient;

    @ManyToOne(fetch = FetchType.LAZY,optional = false)
    @JoinColumn(name = "table_id")
    private TableRestaurant tableRestaurant;


}
