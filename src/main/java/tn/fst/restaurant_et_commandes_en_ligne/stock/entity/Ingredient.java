package tn.fst.restaurant_et_commandes_en_ligne.stock.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PositiveOrZero;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Getter
@Setter
@NoArgsConstructor
public class Ingredient {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank
    @Column(unique = true)
    private String nom;

    private String unite; // kg, L, pièce...

    @NotNull
    @PositiveOrZero
    private Double quantiteStock = 0.0;

    @NotNull
    @PositiveOrZero
    private Double seuilAlerte = 0.0;
}


