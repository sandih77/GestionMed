package gestionmed.service.medicament;

import java.util.List;

import org.springframework.stereotype.Service;

import gestionmed.entity.Medicament;
import gestionmed.repository.MedicamentRepository;
import jakarta.transaction.Transactional;

@Service
public class MedicamentService {
    private final MedicamentRepository medicamentRepository;

    public MedicamentService(MedicamentRepository medicamentRepository) {
        this.medicamentRepository = medicamentRepository;
    }

    @Transactional
    public List<Medicament> findAll() {
        return this.medicamentRepository.findAll();
    }

    @Transactional
    public Medicament save(Medicament medicament) {
        return this.medicamentRepository.save(medicament);
    }

    public Medicament findById(int id) {
        return this.medicamentRepository.findById(id).orElse(null);
    }

    @Transactional
    public Medicament update(int id, Medicament medicament) {
        Medicament existing = this.medicamentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Medicmanent introuvable"));
        existing.setNom(medicament.getNom());
        return this.medicamentRepository.save(existing);
    }

    @Transactional
    public void delete(Medicament medicamentToRemove) {
        Medicament medicament = this.medicamentRepository.findById(medicamentToRemove.getId())
                .orElseThrow(() -> new RuntimeException("Medicament introuvable"));

        this.medicamentRepository.delete(medicament);
    }
}
