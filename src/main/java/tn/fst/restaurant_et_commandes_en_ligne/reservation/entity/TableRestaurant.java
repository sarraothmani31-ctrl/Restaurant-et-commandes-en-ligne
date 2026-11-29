package tn.fst.restaurant_et_commandes_en_ligne.reservation.entity;

import jakarta.persistence.*;
import lombok.*;

import javax.print.DocFlavor;

@Entity
@Getter @Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Table(name="table_restaurant")
public class TableRestaurant {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false ,unique = true)
    private Integer numero;

    @Column( nullable = false)
    private Integer capacite;

    @Column(nullable = false)
    @Builder.Default
    private Boolean active =true;



}
