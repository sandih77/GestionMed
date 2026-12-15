package gestionmed.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import gestionmed.entity.Parametre;

@Repository
public interface ParametreRepository extends JpaRepository<Parametre, Integer> {

}
