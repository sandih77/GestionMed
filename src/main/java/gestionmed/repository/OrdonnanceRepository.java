package gestionmed.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import gestionmed.entity.Ordonnance;

@Repository
public interface OrdonnanceRepository extends JpaRepository<Ordonnance, Integer> {

}
