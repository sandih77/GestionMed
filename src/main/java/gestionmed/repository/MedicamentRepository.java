package gestionmed.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import gestionmed.entity.Medicament;

@Repository
public interface MedicamentRepository extends JpaRepository<Medicament, Integer> {

}
