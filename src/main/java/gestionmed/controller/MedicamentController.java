package gestionmed.controller;

import org.springframework.context.ApplicationContext;

import gestionmed.entity.Medicament;
import gestionmed.service.medicament.MedicamentService;
import mg.core.annotation.Authenticate;
import mg.core.annotation.Controller;
import mg.core.annotation.Role;
import mg.core.annotation.UrlMapping;
import mg.core.model.ModelAndView;

@Controller
public class MedicamentController {
    private MedicamentService medicamentService;

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/medicament")
    public ModelAndView findAllMedicament(ApplicationContext context) {
        ModelAndView mv = new ModelAndView();
        medicamentService = context.getBean(MedicamentService.class);
        mv.addAttribute("medicament", medicamentService.findAll());
        mv.setView("medicament/liste");
        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/medicament/nouveau")
    public ModelAndView showMedicamentForm() {
        ModelAndView mv = new ModelAndView();
        mv.addAttribute("medicament", null);
        mv.setView("medicament/saisie");
        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/medicament/register", method = "POST")
    public ModelAndView register(ApplicationContext context, Medicament medicament) {
        ModelAndView mv = new ModelAndView();
        medicamentService = context.getBean((MedicamentService.class));
        try {
            medicamentService.save(medicament);
            mv.addAttribute("success", "Medicament enregistre avec succes");
            mv.setView("redirect:/medicament");
        } catch (Exception e) {
            mv.addAttribute("error", e.getMessage());
            mv.addAttribute("medicament", medicament);
            mv.setView("medicament/saisie");
        }
        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/medicament/modifier")
    public ModelAndView edit(ApplicationContext context, int id) {
        ModelAndView mv = new ModelAndView();

        medicamentService = context.getBean(MedicamentService.class);

        Medicament medicament = medicamentService.findById(id);

        if (medicament == null) {
            mv.addAttribute("error", "Medicament introuvable");
            mv.setView("redirect:/medicament");
            return mv;
        }

        mv.addAttribute("medicament", medicament);
        mv.setView("medicament/saisie");

        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/medicament/update", method = "POST")
    public ModelAndView update(ApplicationContext context, int id, Medicament medicament) {
        ModelAndView mv = new ModelAndView();
        medicamentService = context.getBean(MedicamentService.class);

        try {
            medicamentService.update(id, medicament);

            mv.addAttribute("success", "Medicament modifie avec succes");
            mv.setView("redirect:/medicament");

        } catch (Exception e) {
            mv.addAttribute("error", e.getMessage());
            mv.addAttribute("medicament", medicament);
            mv.setView("medicament/saisie");
        }

        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/medicament/delete", method = "POST")
    public ModelAndView delete(ApplicationContext context, int id) {
        ModelAndView mv = new ModelAndView();
        medicamentService = context.getBean(MedicamentService.class);
        Medicament medicament = medicamentService.findById(id);
        try {
            medicamentService.delete(medicament);
            mv.addAttribute("success", "Medicament supprime avec succes");
            mv.setView("redirect:/medicament");
        } catch (Exception e) {
            mv.addAttribute("error", "Erreur lors de la suppression : " + e.getMessage());
            mv.setView("redirect:/medicament");
        }

        return mv;
    }
}
