package tn.essat.project.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import tn.essat.project.model.Entreprise;

@Repository
public interface IEntreprise extends JpaRepository<Entreprise,Integer>♦ {
}
