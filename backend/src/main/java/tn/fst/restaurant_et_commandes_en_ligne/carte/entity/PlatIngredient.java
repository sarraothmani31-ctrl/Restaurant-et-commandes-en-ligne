package tn.fst.restaurant_et_commandes_en_ligne.carte.entity;

import tn.fst.restaurant_et_commandes_en_ligne.stock.entity.Ingredient;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Getter
@Setter
@NoArgsConstructor
public class PlatIngredient {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    private Plat plat;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    private Ingredient ingredient;

    private Double quantiteNecessaire; // quantité d'ingrédient pour 1 plat
}
