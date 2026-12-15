package gestionmed.service.consultation;

import org.springframework.stereotype.Service;

import gestionmed.entity.Parametre;
import gestionmed.repository.ParametreRepository;
import jakarta.transaction.Transactional;

@Service
public class ParametreService {
    private final ParametreRepository parametreRepository;

    public ParametreService(ParametreRepository parametreRepository) {
        this.parametreRepository = parametreRepository;
    }

    @Transactional
    public Parametre save(Parametre parametre) {
        return this.parametreRepository.save(parametre);
    }
}
