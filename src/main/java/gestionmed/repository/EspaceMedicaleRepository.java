package gestionmed.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import gestionmed.entity.EspaceMedicale;

@Repository
public interface EspaceMedicaleRepository extends JpaRepository<EspaceMedicale, Integer> {

}
