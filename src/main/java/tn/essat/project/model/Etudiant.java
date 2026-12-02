package tn.essat.project.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;

@Entity
@NoArgsConstructor
@Getter
@Setter
public class Etudiant {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    private String nom ;
    private String prenom;
    private String specialite;
    private String resume;

    public Etudiant (int id, String nom, String prenom, String resume){
        this.id= id;
        this.nom = nom;
        this.prenom = prenom;
        this.resume = resume;
    }
}

