package tn.essat.project.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import tn.essat.project.dao.IEntreprise;
import tn.essat.project.dao.IEtudiant;
import tn.essat.project.dao.IStage;

@Controller
public class AppCrt {
    @Autowired
    IEntreprise daoEnt;
    @Autowired
    IEtudiant daoEtu;
    @Autowired
    IStage daoStg;

    //getAllStage
    @GetMapping("/home")
    public String f1(Model m){
        m.addAttribute("liste",daoStg.findAll());
        return "Condidatures";
    }
    //getStagebyEntrepriseId
    //getAllCandidature
    //getAllStage
    //get
}
