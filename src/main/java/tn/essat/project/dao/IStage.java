package tn.essat.project.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import tn.essat.project.model.Stage;

@Repository
public interface IStage extends JpaRepository<Stage,Integer> {

}
