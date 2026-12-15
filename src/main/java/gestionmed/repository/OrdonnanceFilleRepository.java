package gestionmed.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import gestionmed.entity.OrdonnanceFille;

@Repository
public interface OrdonnanceFilleRepository extends JpaRepository<OrdonnanceFille, Integer> {

}
