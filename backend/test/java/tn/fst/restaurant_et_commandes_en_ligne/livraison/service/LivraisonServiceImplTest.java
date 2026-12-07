package tn.fst.restaurant_et_commandes_en_ligne.livraison.service;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import tn.fst.restaurant_et_commandes_en_ligne.commande.entity.Commande;
import tn.fst.restaurant_et_commandes_en_ligne.commande.repository.CommandeRepository;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutLivraison;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.TypeCommande;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.BusinessException;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ConflictException;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivraisonMapper;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivraisonRequestDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivraisonResponseDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.entity.Livraison;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.entity.Livreur;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.repository.LivraisonRepository;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.repository.LivreurRepository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyCollection;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class LivraisonServiceImplTest {

    @Mock
    private LivraisonRepository livraisonRepository;

    @Mock
    private LivreurRepository livreurRepository;

    @Mock
    private CommandeRepository commandeRepository;

    private LivraisonServiceImpl service;

    @BeforeEach
    void setUp() {
        service = new LivraisonServiceImpl(
                livraisonRepository, livreurRepository, commandeRepository, new LivraisonMapper());
    }

    @Test
    void planifier_sansLivreur_creeStatutAAffecter() {
        Commande cmd = creerCommande(10L, TypeCommande.LIVRAISON, StatutCommande.PRETE);
        LivraisonRequestDto req = LivraisonRequestDto.builder()
                .commandeId(10L)
                .adresseLivraison("12 Avenue Habib Bourguiba, Tunis")
                .build();

        when(commandeRepository.findById(10L)).thenReturn(Optional.of(cmd));
        when(livraisonRepository.existsByCommandeIdAndStatutIn(eq(10L), anyCollection())).thenReturn(false);
        when(livraisonRepository.save(any(Livraison.class))).thenAnswer(inv -> {
            Livraison l = inv.getArgument(0);
            l.setId(100L);
            return l;
        });

        LivraisonResponseDto res = service.planifier(req);

        assertEquals(100L, res.getId());
        assertEquals(StatutLivraison.A_AFFECTER, res.getStatut());
        assertEquals(10L, res.getCommandeId());
        assertNull(res.getLivreurId());
    }

    @Test
    void planifier_commandeSurPlace_lanceBusinessException() {
        Commande cmd = creerCommande(11L, TypeCommande.SUR_PLACE, StatutCommande.EN_ATTENTE);
        LivraisonRequestDto req = LivraisonRequestDto.builder()
                .commandeId(11L)
                .adresseLivraison("12 Rue de Marseille")
                .build();

        when(commandeRepository.findById(11L)).thenReturn(Optional.of(cmd));

        assertThrows(BusinessException.class, () -> service.planifier(req));
    }

    @Test
    void planifier_livraisonDejaExistante_lanceConflictException() {
        Commande cmd = creerCommande(12L, TypeCommande.LIVRAISON, StatutCommande.PRETE);
        LivraisonRequestDto req = LivraisonRequestDto.builder()
                .commandeId(12L)
                .adresseLivraison("12 Rue de Marseille")
                .build();

        when(commandeRepository.findById(12L)).thenReturn(Optional.of(cmd));
        when(livraisonRepository.existsByCommandeIdAndStatutIn(eq(12L), anyCollection())).thenReturn(true);

        assertThrows(ConflictException.class, () -> service.planifier(req));
    }

    @Test
    void affecter_livreurDisponible_passeEnCoursEtRendLivreurIndisponible() {
        Commande cmd = creerCommande(10L, TypeCommande.LIVRAISON, StatutCommande.PRETE);
        Livraison livraison = Livraison.builder()
                .id(5L)
                .adresseLivraison("Tunis")
                .statut(StatutLivraison.A_AFFECTER)
                .commande(cmd)
                .build();
        Livreur livreur = Livreur.builder()
                .id(3L).nom("Mansouri").prenom("Amine").telephone("20112233").disponible(true)
                .build();

        when(livraisonRepository.findById(5L)).thenReturn(Optional.of(livraison));
        when(livreurRepository.findById(3L)).thenReturn(Optional.of(livreur));
        when(livraisonRepository.existsByLivreurIdAndStatut(3L, StatutLivraison.EN_COURS)).thenReturn(false);
        when(livraisonRepository.save(any(Livraison.class))).thenAnswer(inv -> inv.getArgument(0));

        LivraisonResponseDto res = service.affecter(5L, 3L);

        assertEquals(StatutLivraison.EN_COURS, res.getStatut());
        assertEquals(3L, res.getLivreurId());
        assertEquals("Amine Mansouri", res.getLivreurNomComplet());
        assertFalse(livreur.getDisponible());
    }

    @Test
    void evoluerStatut_enCoursVersLivree_libereLivreurEtTermineCommande() {
        Commande cmd = creerCommande(10L, TypeCommande.LIVRAISON, StatutCommande.PRETE);
        Livreur livreur = Livreur.builder()
                .id(3L).nom("Mansouri").prenom("Amine").telephone("20112233").disponible(false)
                .build();
        Livraison livraison = Livraison.builder()
                .id(5L)
                .adresseLivraison("Tunis")
                .statut(StatutLivraison.EN_COURS)
                .commande(cmd)
                .livreur(livreur)
                .build();

        when(livraisonRepository.findById(5L)).thenReturn(Optional.of(livraison));
        when(livraisonRepository.save(any(Livraison.class))).thenAnswer(inv -> inv.getArgument(0));

        LivraisonResponseDto res = service.evoluerStatut(5L, StatutLivraison.LIVREE);

        assertEquals(StatutLivraison.LIVREE, res.getStatut());
        assertNotNull(res.getDateLivraison());
        assertTrue(livreur.getDisponible());
        assertEquals(StatutCommande.TERMINEE, cmd.getStatut());
    }

    @Test
    void evoluerStatut_aAffecterDirectementVersLivree_lanceBusinessException() {
        Commande cmd = creerCommande(10L, TypeCommande.LIVRAISON, StatutCommande.PRETE);
        Livraison livraison = Livraison.builder()
                .id(5L)
                .adresseLivraison("Tunis")
                .statut(StatutLivraison.A_AFFECTER)
                .commande(cmd)
                .build();

        when(livraisonRepository.findById(5L)).thenReturn(Optional.of(livraison));

        assertThrows(BusinessException.class, () -> service.evoluerStatut(5L, StatutLivraison.LIVREE));
    }

    @Test
    void consulterTout_parStatut() {
        Commande cmd = creerCommande(10L, TypeCommande.LIVRAISON, StatutCommande.PRETE);
        Livraison l = Livraison.builder()
                .id(5L).adresseLivraison("Ariana").statut(StatutLivraison.A_AFFECTER).commande(cmd)
                .build();

        when(livraisonRepository.findByStatut(StatutLivraison.A_AFFECTER)).thenReturn(List.of(l));

        List<LivraisonResponseDto> list = service.consulterTout(StatutLivraison.A_AFFECTER, null, null);
        assertEquals(1, list.size());
        assertEquals("Ariana", list.get(0).getAdresseLivraison());
    }

    private Commande creerCommande(Long id, TypeCommande type, StatutCommande statut) {
        return Commande.builder()
                .id(id)
                .dateCommande(LocalDateTime.now())
                .montantTotal(45.5)
                .type(type)
                .statut(statut)
                .nomClient("Meriem")
                .telephoneClient("50123456")
                .build();
    }
}
