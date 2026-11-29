package tn.fst.restaurant_et_commandes_en_ligne.livraison.controller;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import tn.fst.restaurant_et_commandes_en_ligne.common.enums.StatutLivraison;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.GlobalExceptionHandler;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.ResourceNotFoundException;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivraisonResponseDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivreurResponseDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.service.LivraisonService;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.service.LivreurService;

import java.util.List;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@ExtendWith(MockitoExtension.class)
class LivreurControllerTest {

    @Mock
    private LivreurService livreurService;

    @Mock
    private LivraisonService livraisonService;

    private MockMvc mockMvc;

    @BeforeEach
    void setUp() {
        LivreurController controller = new LivreurController(livreurService, livraisonService);
        mockMvc = MockMvcBuilders.standaloneSetup(controller)
                .setControllerAdvice(new GlobalExceptionHandler())
                .build();
    }

    @Test
    void enregistrerLivreur_retourne201() throws Exception {
        LivreurResponseDto response = LivreurResponseDto.builder()
                .id(1L).nom("Khelifi").prenom("Omar").telephone("21112233").disponible(true)
                .build();

        when(livreurService.enregistrerLivreur(any())).thenReturn(response);

        mockMvc.perform(post("/api/livreurs")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {"nom":"Khelifi","prenom":"Omar","telephone":"21112233"}
                                """))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.id").value(1))
                .andExpect(jsonPath("$.nom").value("Khelifi"))
                .andExpect(jsonPath("$.disponible").value(true));
    }

    @Test
    void obtenirLivreur_introuvable_retourne404Standardise() throws Exception {
        when(livreurService.obtenirLivreur(42L))
                .thenThrow(new ResourceNotFoundException("Livreur", "id", 42L));

        mockMvc.perform(get("/api/livreurs/42"))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.status").value(404))
                .andExpect(jsonPath("$.path").value("/api/livreurs/42"));
    }

    @Test
    void listerLivraisonsParLivreur_retourne200() throws Exception {
        LivraisonResponseDto liv = LivraisonResponseDto.builder()
                .id(7L).adresseLivraison("Bardo").statut(StatutLivraison.EN_COURS).livreurId(1L)
                .build();

        when(livraisonService.consulterParLivreur(1L, StatutLivraison.EN_COURS)).thenReturn(List.of(liv));

        mockMvc.perform(get("/api/livreurs/1/livraisons").param("statut", "EN_COURS"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].id").value(7))
                .andExpect(jsonPath("$[0].statut").value("EN_COURS"));
    }
}
