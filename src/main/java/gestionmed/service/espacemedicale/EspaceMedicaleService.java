package gestionmed.service.espacemedicale;

import java.util.List;

import org.springframework.stereotype.Service;

import gestionmed.entity.EspaceMedicale;
import gestionmed.repository.EspaceMedicaleRepository;
import jakarta.transaction.Transactional;

@Service
public class EspaceMedicaleService {
    private final EspaceMedicaleRepository espaceMedicaleRepository;

    public EspaceMedicaleService(EspaceMedicaleRepository espaceMedicaleRepository) {
        this.espaceMedicaleRepository = espaceMedicaleRepository;
    }

    @Transactional
    public List<EspaceMedicale> findAll() {
        return this.espaceMedicaleRepository.findAll();
    }

    @Transactional
    public EspaceMedicale save(EspaceMedicale espaceMedicale) {
        return this.espaceMedicaleRepository.save(espaceMedicale);
    }

    public EspaceMedicale findById(int id) {
        return this.espaceMedicaleRepository.findById(id).orElse(null);
    }

    @Transactional
    public EspaceMedicale update(int id, EspaceMedicale espaceMedicale) {
        EspaceMedicale existing = this.espaceMedicaleRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Espace medicale introuvable"));

        existing.setNom(espaceMedicale.getNom());

        return this.espaceMedicaleRepository.save(existing);
    }

    @Transactional
    public void delete(EspaceMedicale espaceMedicaleToRemove) {
        EspaceMedicale espaceMedicale = this.espaceMedicaleRepository.findById(espaceMedicaleToRemove.getId())
                .orElseThrow(() -> new RuntimeException("Espace medicale introuvable"));
        this.espaceMedicaleRepository.delete(espaceMedicale);
    }
}
