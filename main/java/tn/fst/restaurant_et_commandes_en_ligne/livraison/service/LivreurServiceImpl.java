package tn.fst.restaurant_et_commandes_en_ligne.livraison.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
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

@Service
@RequiredArgsConstructor
@Transactional
public class LivreurServiceImpl implements LivreurService {

    private final LivreurRepository livreurRepository;
    private final LivraisonRepository livraisonRepository;
    private final LivraisonMapper livraisonMapper;

    @Override
    public LivreurResponseDto enregistrerLivreur(LivreurRequestDto requete) {
        validerRequete(requete);
        String telephoneNormalise = requete.getTelephone().trim();

        if (livreurRepository.existsByTelephone(telephoneNormalise)) {
            throw new ConflictException("Numéro de téléphone déjà enregistré : " + telephoneNormalise);
        }

        Livreur nouveauLivreur = Livreur.builder()
                .nom(requete.getNom().trim())
                .prenom(requete.getPrenom().trim())
                .telephone(telephoneNormalise)
                .disponible(requete.getDisponible() != null ? requete.getDisponible() : Boolean.TRUE)
                .build();

        return livraisonMapper.toLivreurDto(livreurRepository.save(nouveauLivreur));
    }

    @Override
    @Transactional(readOnly = true)
    public List<LivreurResponseDto> listerLivreurs(Boolean disponible) {
        List<Livreur> liste = (disponible != null)
                ? livreurRepository.findByDisponible(disponible)
                : livreurRepository.findAll();
        return liste.stream()
                .map(livraisonMapper::toLivreurDto)
                .toList();
    }

    @Override
    @Transactional(readOnly = true)
    public LivreurResponseDto obtenirLivreur(Long id) {
        return livraisonMapper.toLivreurDto(recupererOuErreur(id));
    }

    @Override
    public LivreurResponseDto modifierLivreur(Long id, LivreurRequestDto requete) {
        validerRequete(requete);
        Livreur livreur = recupererOuErreur(id);
        String telephoneNormalise = requete.getTelephone().trim();

        if (livreurRepository.existsByTelephoneAndIdNot(telephoneNormalise, id)) {
            throw new ConflictException("Un autre livreur utilise déjà ce numéro : " + telephoneNormalise);
        }
        verifierDisponibiliteModifiable(id, requete.getDisponible());

        livreur.setNom(requete.getNom().trim());
        livreur.setPrenom(requete.getPrenom().trim());
        livreur.setTelephone(telephoneNormalise);
        if (requete.getDisponible() != null) {
            livreur.setDisponible(requete.getDisponible());
        }

        return livraisonMapper.toLivreurDto(livreurRepository.save(livreur));
    }

    @Override
    public LivreurResponseDto changerDisponibilite(Long id, Boolean disponible) {
        if (disponible == null) {
            throw new BusinessException("L'état de disponibilité est obligatoire");
        }
        Livreur livreur = recupererOuErreur(id);
        verifierDisponibiliteModifiable(id, disponible);
        livreur.setDisponible(disponible);
        return livraisonMapper.toLivreurDto(livreurRepository.save(livreur));
    }

    @Override
    public void supprimerLivreur(Long id) {
        Livreur livreur = recupererOuErreur(id);
        if (livraisonRepository.existsByLivreurId(id)) {
            throw new ConflictException("Impossible de supprimer ce livreur car il est associé à des livraisons");
        }
        livreurRepository.delete(livreur);
    }

    private void verifierDisponibiliteModifiable(Long livreurId, Boolean cibleDisponible) {
        if (Boolean.TRUE.equals(cibleDisponible)
                && livraisonRepository.existsByLivreurIdAndStatut(livreurId, StatutLivraison.EN_COURS)) {
            throw new BusinessException("Ce livreur a actuellement une livraison en cours");
        }
    }

    private Livreur recupererOuErreur(Long id) {
        return livreurRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Livreur", "id", id));
    }

    private void validerRequete(LivreurRequestDto requete) {
        if (requete == null
                || estVide(requete.getNom())
                || estVide(requete.getPrenom())
                || estVide(requete.getTelephone())) {
            throw new BusinessException("Les champs nom, prénom et téléphone du livreur sont obligatoires");
        }
    }

    private boolean estVide(String valeur) {
        return valeur == null || valeur.trim().isEmpty();
    }
}
