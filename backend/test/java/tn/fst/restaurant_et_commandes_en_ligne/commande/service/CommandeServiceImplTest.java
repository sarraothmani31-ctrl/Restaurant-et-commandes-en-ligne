package tn.fst.restaurant_et_commandes_en_ligne.commande.service;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.Plat;
import tn.fst.restaurant_et_commandes_en_ligne.carte.entity.PlatIngredient;
import tn.fst.restaurant_et_commandes_en_ligne.carte.service.PlatService;
import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.CommandeMapper;
import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.CommandeRequestDto;
import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.CommandeResponseDto;
import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.CommandeUpdateDto;
import tn.fst.restaurant_et_commandes_en_ligne.commande.dto.LigneCommandeRequestDto;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.Commande;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.LigneCommande;
import tn.fst.restaurant_et_commandes_en_ligne.commande.repository.CommandeRepository;
import tn.fst.restaurant_et_commandes_en_ligne.commande.repository.LigneCommandeRepository;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.TypeCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.BusinessException;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ConflictException;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.repository.LivraisonRepository;
import tn.fst.restaurant_et_commandes_en_ligne.stock.entity.Ingredient;
import tn.fst.restaurant_et_commandes_en_ligne.stock.service.IngredientService;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyCollection;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class CommandeServiceImplTest {

    @Mock
    private CommandeRepository commandeRepository;

    @Mock
    private LigneCommandeRepository ligneRepository;

    @Mock
    private LivraisonRepository livraisonRepository;

    @Mock
    private PlatService platService;

    @Mock
    private IngredientService ingredientService;

    private CommandeServiceImpl service;

    @BeforeEach
    void setUp() {
        service = new CommandeServiceImpl(commandeRepository, ligneRepository, livraisonRepository,
                platService, ingredientService, new CommandeMapper());
    }

    @Test
    void creer_fusionneLesDoublonsEtCalculeLeMontant() {
        Plat plat = creerPlat(1L, "Margherita", 12.5, true);
        when(platService.getPlat(1L)).thenReturn(plat);
        when(commandeRepository.save(any(Commande.class))).thenAnswer(i -> i.getArgument(0));

        CommandeRequestDto req = CommandeRequestDto.builder()
                .type(TypeCommande.SUR_PLACE)
                .nomClient(" Meriem ")
                .telephoneClient("50123456")
                .lignes(List.of(
                        new LigneCommandeRequestDto(1L, 1),
                        new LigneCommandeRequestDto(1L, 2)))
                .build();

        CommandeResponseDto res = service.creer(req);

        assertEquals(StatutCommande.EN_ATTENTE, res.getStatut());
        assertEquals("Meriem", res.getNomClient());
        assertEquals(1, res.getLignes().size());
        assertEquals(3, res.getLignes().get(0).getQuantite());
        assertEquals(37.5, res.getLignes().get(0).getSousTotal());
        assertEquals(37.5, res.getMontantTotal());
        verify(platService, never()).deduireStock(anyLong(), anyInt());
    }

    @Test
    void creer_platIndisponible_leveBusinessException() {
        when(platService.getPlat(1L)).thenReturn(creerPlat(1L, "Margherita", 12.5, false));

        CommandeRequestDto req = CommandeRequestDto.builder()
                .type(TypeCommande.A_EMPORTER)
                .nomClient("Meriem")
                .telephoneClient("50123456")
                .lignes(List.of(new LigneCommandeRequestDto(1L, 1)))
                .build();

        assertThrows(BusinessException.class, () -> service.creer(req));
        verify(commandeRepository, never()).save(any());
    }

    @Test
    void creer_sansLigne_leveBusinessException() {
        CommandeRequestDto req = CommandeRequestDto.builder()
                .type(TypeCommande.A_EMPORTER)
                .nomClient("Meriem")
                .telephoneClient("50123456")
                .lignes(List.of())
                .build();

        assertThrows(BusinessException.class, () -> service.creer(req));
    }

    @Test
    void evoluerStatut_enAttenteVersEnPreparation_deduitLeStock() {
        Commande cmd = creerCommandeAvecLigne(10L, StatutCommande.EN_ATTENTE, 3);
        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));
        when(commandeRepository.save(any(Commande.class))).thenAnswer(i -> i.getArgument(0));

        CommandeResponseDto res = service.evoluerStatut(10L, StatutCommande.EN_PREPARATION);

        assertEquals(StatutCommande.EN_PREPARATION, res.getStatut());
        verify(platService).deduireStock(1L, 3);
    }

    @Test
    void evoluerStatut_transitionInterdite_leveBusinessException() {
        Commande cmd = creerCommandeAvecLigne(10L, StatutCommande.EN_ATTENTE, 1);
        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));

        assertThrows(BusinessException.class, () -> service.evoluerStatut(10L, StatutCommande.TERMINEE));
        verify(commandeRepository, never()).save(any());
    }

    @Test
    void evoluerStatut_commandeTerminee_neChangePlus() {
        Commande cmd = creerCommandeAvecLigne(10L, StatutCommande.TERMINEE, 1);
        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));

        assertThrows(BusinessException.class, () -> service.evoluerStatut(10L, StatutCommande.ANNULEE));
    }

    @Test
    void evoluerStatut_annulationEnPreparation_restaureLeStock() {
        Commande cmd = creerCommandeAvecLigne(10L, StatutCommande.EN_PREPARATION, 2);
        Plat plat = cmd.getLignes().get(0).getPlat();

        Ingredient mozzarella = new Ingredient();
        mozzarella.setId(5L);
        PlatIngredient pi = new PlatIngredient();
        pi.setPlat(plat);
        pi.setIngredient(mozzarella);
        pi.setQuantiteNecessaire(0.5);
        plat.getRecette().add(pi);

        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));
        when(commandeRepository.save(any(Commande.class))).thenAnswer(i -> i.getArgument(0));

        CommandeResponseDto res = service.evoluerStatut(10L, StatutCommande.ANNULEE);

        assertEquals(StatutCommande.ANNULEE, res.getStatut());
        verify(ingredientService).ajouterStock(5L, 1.0);
    }

    @Test
    void evoluerStatut_annulationAvecLivraisonEnCours_leveBusinessException() {
        Commande cmd = creerCommandeAvecLigne(10L, StatutCommande.EN_PREPARATION, 1);
        cmd.setType(TypeCommande.LIVRAISON);
        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));
        when(livraisonRepository.existsByCommandeIdAndStatutIn(eq(10L), anyCollection())).thenReturn(true);

        assertThrows(BusinessException.class, () -> service.evoluerStatut(10L, StatutCommande.ANNULEE));
        verify(ingredientService, never()).ajouterStock(anyLong(), anyDouble());
    }

    @Test
    void modifierInformations_commandeNonEnAttente_leveBusinessException() {
        Commande cmd = creerCommandeAvecLigne(10L, StatutCommande.EN_PREPARATION, 1);
        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));

        CommandeUpdateDto dto = CommandeUpdateDto.builder().nomClient("Autre").build();

        assertThrows(BusinessException.class, () -> service.modifierInformations(10L, dto));
    }

    @Test
    void modifierInformations_enAttente_changeLeNomDuClient() {
        Commande cmd = creerCommandeAvecLigne(10L, StatutCommande.EN_ATTENTE, 1);
        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));
        when(commandeRepository.save(any(Commande.class))).thenAnswer(i -> i.getArgument(0));

        CommandeResponseDto res = service.modifierInformations(10L,
                CommandeUpdateDto.builder().nomClient("  Sami ").build());

        assertEquals("Sami", res.getNomClient());
    }

    @Test
    void retirer_commandeEnPreparation_leveBusinessException() {
        Commande cmd = creerCommandeAvecLigne(10L, StatutCommande.EN_PREPARATION, 1);
        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));

        assertThrows(BusinessException.class, () -> service.retirer(10L));
        verify(commandeRepository, never()).delete(any());
    }

    @Test
    void retirer_commandeAvecLivraison_leveConflictException() {
        Commande cmd = creerCommandeAvecLigne(10L, StatutCommande.ANNULEE, 1);
        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));
        when(livraisonRepository.findByCommandeId(10L))
                .thenReturn(List.of(new tn.fst.restaurant_et_commandes_en_ligne.livraison.entity.Livraison()));

        assertThrows(ConflictException.class, () -> service.retirer(10L));
    }

    @Test
    void retirer_commandeEnAttente_supprime() {
        Commande cmd = creerCommandeAvecLigne(10L, StatutCommande.EN_ATTENTE, 1);
        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));
        when(livraisonRepository.findByCommandeId(10L)).thenReturn(List.of());

        service.retirer(10L);

        verify(commandeRepository).delete(cmd);
    }

    private Plat creerPlat(Long id, String nom, double prix, boolean disponible) {
        Plat p = new Plat();
        p.setId(id);
        p.setNom(nom);
        p.setPrix(prix);
        p.setDisponible(disponible);
        return p;
    }

    private Commande creerCommandeAvecLigne(Long id, StatutCommande statut, int quantite) {
        Plat plat = creerPlat(1L, "Margherita", 12.5, true);
        Commande cmd = Commande.builder()
                .id(id)
                .dateCommande(LocalDateTime.now())
                .montantTotal(12.5 * quantite)
                .type(TypeCommande.SUR_PLACE)
                .statut(statut)
                .nomClient("Meriem")
                .telephoneClient("50123456")
                .build();
        cmd.getLignes().add(LigneCommande.builder()
                .id(1L)
                .commande(cmd)
                .plat(plat)
                .quantite(quantite)
                .prixUnitaire(12.5)
                .sousTotal(12.5 * quantite)
                .build());
        return cmd;
    }
}
