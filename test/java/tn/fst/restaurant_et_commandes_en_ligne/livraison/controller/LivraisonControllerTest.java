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
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.BusinessException;
import tn.fst.restaurant_et_commandes_en_ligne.common.exception.GlobalExceptionHandler;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.dto.LivraisonResponseDto;
import tn.fst.restaurant_et_commandes_en_ligne.livraison.service.LivraisonService;

import java.util.List;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@ExtendWith(MockitoExtension.class)
class LivraisonControllerTest {

    @Mock
    private LivraisonService livraisonService;

    private MockMvc mockMvc;

    @BeforeEach
    void setUp() {
        LivraisonController controller = new LivraisonController(livraisonService);
        mockMvc = MockMvcBuilders.standaloneSetup(controller)
                .setControllerAdvice(new GlobalExceptionHandler())
                .build();
    }

    @Test
    void planifierLivraison_retourne201() throws Exception {
        LivraisonResponseDto dto = LivraisonResponseDto.builder()
                .id(10L)
                .adresseLivraison("Lac 2, Tunis")
                .statut(StatutLivraison.A_AFFECTER)
                .commandeId(4L)
                .build();

        when(livraisonService.planifier(any())).thenReturn(dto);

        mockMvc.perform(post("/api/livraisons")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {"commandeId":4,"adresseLivraison":"Lac 2, Tunis"}
                                """))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.id").value(10))
                .andExpect(jsonPath("$.statut").value("A_AFFECTER"));
    }

    @Test
    void affecterLivreur_retourne200() throws Exception {
        LivraisonResponseDto dto = LivraisonResponseDto.builder()
                .id(10L)
                .statut(StatutLivraison.EN_COURS)
                .livreurId(2L)
                .livreurNomComplet("Amine Mansouri")
                .build();

        when(livraisonService.affecter(10L, 2L)).thenReturn(dto);

        mockMvc.perform(patch("/api/livraisons/10/affecter")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {"livreurId":2}
                                """))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.statut").value("EN_COURS"))
                .andExpect(jsonPath("$.livreurId").value(2));
    }

    @Test
    void changerStatut_transitionInvalide_retourne400() throws Exception {
        when(livraisonService.evoluerStatut(10L, StatutLivraison.LIVREE))
                .thenThrow(new BusinessException("Transition invalide"));

        mockMvc.perform(patch("/api/livraisons/10/statut")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {"statut":"LIVREE"}
                                """))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.status").value(400))
                .andExpect(jsonPath("$.message").value("Transition invalide"));
    }

    @Test
    void listerAAffecter_retourne200() throws Exception {
        LivraisonResponseDto dto = LivraisonResponseDto.builder()
                .id(11L).adresseLivraison("Menzah 6").statut(StatutLivraison.A_AFFECTER)
                .build();

        when(livraisonService.consulterTout(StatutLivraison.A_AFFECTER, null, null))
                .thenReturn(List.of(dto));

        mockMvc.perform(get("/api/livraisons/a-affecter"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].id").value(11));
    }
}
