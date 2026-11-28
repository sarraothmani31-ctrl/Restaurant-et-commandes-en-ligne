package tn.fst.restaurant_et_commandes_en_ligne.livraison.service;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutLivraison;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.BusinessException;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ConflictException;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ResourceNotFoundException;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivraisonMapper;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivreurRequestDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivreurResponseDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.entity.Livreur;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.repository.LivraisonRepository;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.repository.LivreurRepository;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class LivreurServiceImplTest {

    @Mock
    private LivreurRepository livreurRepository;

    @Mock
    private LivraisonRepository livraisonRepository;

    private LivreurServiceImpl service;

    @BeforeEach
    void setUp() {
        service = new LivreurServiceImpl(livreurRepository, livraisonRepository, new LivraisonMapper());
    }

    @Test
    void enregistrerLivreur_succesAvecDisponibiliteParDefaut() {
        LivreurRequestDto req = LivreurRequestDto.builder()
                .nom("Ben Ali")
                .prenom("Sami")
                .telephone("22334455")
                .build();

        when(livreurRepository.existsByTelephone("22334455")).thenReturn(false);
        when(livreurRepository.save(any(Livreur.class))).thenAnswer(inv -> {
            Livreur l = inv.getArgument(0);
            l.setId(1L);
            return l;
        });

        LivreurResponseDto res = service.enregistrerLivreur(req);

        assertEquals(1L, res.getId());
        assertEquals("Ben Ali", res.getNom());
        assertEquals("Sami", res.getPrenom());
        assertEquals("22334455", res.getTelephone());
        assertTrue(res.getDisponible());
    }

    @Test
    void enregistrerLivreur_telephoneExistant_lanceConflictException() {
        LivreurRequestDto req = LivreurRequestDto.builder()
                .nom("Ben Ali")
                .prenom("Sami")
                .telephone("22334455")
                .build();

        when(livreurRepository.existsByTelephone("22334455")).thenReturn(true);

        assertThrows(ConflictException.class, () -> service.enregistrerLivreur(req));
        verify(livreurRepository, never()).save(any());
    }

    @Test
    void enregistrerLivreur_champsManquants_lanceBusinessException() {
        LivreurRequestDto req = LivreurRequestDto.builder()
                .nom(" ")
                .prenom("Sami")
                .telephone("22334455")
                .build();

        assertThrows(BusinessException.class, () -> service.enregistrerLivreur(req));
    }

    @Test
    void obtenirLivreur_introuvable_lanceResourceNotFound() {
        when(livreurRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(ResourceNotFoundException.class, () -> service.obtenirLivreur(99L));
    }

    @Test
    void changerDisponibilite_livreurAvecLivraisonEnCours_lanceBusinessException() {
        Livreur livreur = Livreur.builder()
                .id(1L).nom("Trabelsi").prenom("Youssef").telephone("55667788").disponible(false)
                .build();

        when(livreurRepository.findById(1L)).thenReturn(Optional.of(livreur));
        when(livraisonRepository.existsByLivreurIdAndStatut(1L, StatutLivraison.EN_COURS)).thenReturn(true);

        assertThrows(BusinessException.class, () -> service.changerDisponibilite(1L, true));
    }

    @Test
    void supprimerLivreur_avecLivraisons_lanceConflictException() {
        Livreur livreur = Livreur.builder()
                .id(1L).nom("Trabelsi").prenom("Youssef").telephone("55667788").disponible(true)
                .build();

        when(livreurRepository.findById(1L)).thenReturn(Optional.of(livreur));
        when(livraisonRepository.existsByLivreurId(1L)).thenReturn(true);

        assertThrows(ConflictException.class, () -> service.supprimerLivreur(1L));
        verify(livreurRepository, never()).delete(any());
    }

    @Test
    void listerLivreurs_filtreDisponibles() {
        Livreur libre = Livreur.builder()
                .id(2L).nom("Gharbi").prenom("Nadia").telephone("99887766").disponible(true)
                .build();

        when(livreurRepository.findByDisponible(true)).thenReturn(List.of(libre));

        List<LivreurResponseDto> res = service.listerLivreurs(true);
        assertEquals(1, res.size());
        assertEquals(2L, res.get(0).getId());
    }
}
