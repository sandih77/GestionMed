package gestionmed.controller;

import org.springframework.context.ApplicationContext;

import gestionmed.entity.EspaceMedicale;
import gestionmed.service.espacemedicale.EspaceMedicaleService;
import mg.core.annotation.Authenticate;
import mg.core.annotation.Controller;
import mg.core.annotation.Role;
import mg.core.annotation.UrlMapping;
import mg.core.model.ModelAndView;

@Controller
public class EspaceMedicaleController {
    private EspaceMedicaleService espaceMedicaleService;

    @Authenticate
    @UrlMapping(path = "/espacemedicale")
    public ModelAndView findAllEspaceMedicale(ApplicationContext context) {
        ModelAndView mv = new ModelAndView();
        espaceMedicaleService = context.getBean(EspaceMedicaleService.class);
        mv.addAttribute("espacemedicale", espaceMedicaleService.findAll());
        mv.setView("espacemedicale/liste");
        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/espacemedicale/nouveau")
    public ModelAndView showEspaceMedicaleForm() {
        ModelAndView mv = new ModelAndView();
        mv.addAttribute("espacemedicale", null);
        mv.setView("espacemedicale/saisie");
        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/espacemedicale/register", method = "POST")
    public ModelAndView register(ApplicationContext context, EspaceMedicale espaceMedicale) {
        ModelAndView mv = new ModelAndView();
        espaceMedicaleService = context.getBean((EspaceMedicaleService.class));
        try {
            espaceMedicaleService.save(espaceMedicale);
            mv.addAttribute("success", "Espace medicale enregistre avec succes");
            mv.setView("redirect:/espacemedicale");
        } catch (Exception e) {
            mv.addAttribute("error", e.getMessage());
            mv.addAttribute("espacemedicale", espaceMedicale);
            mv.setView("espacemedicale/saisie");
        }
        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/espacemedicale/modifier")
    public ModelAndView edit(ApplicationContext context, int id) {
        ModelAndView mv = new ModelAndView();

        espaceMedicaleService = context.getBean(EspaceMedicaleService.class);

        EspaceMedicale espaceMedicale = espaceMedicaleService.findById(id);

        if (espaceMedicale == null) {
            mv.addAttribute("error", "Espace medicale introuvable");
            mv.setView("redirect:/espacemedicale");
            return mv;
        }

        mv.addAttribute("espacemedicale", espaceMedicale);
        mv.setView("espacemedicale/saisie");

        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/espacemedicale/update", method = "POST")
    public ModelAndView update(ApplicationContext context, int id, EspaceMedicale espaceMedicale) {
        ModelAndView mv = new ModelAndView();
        espaceMedicaleService = context.getBean(EspaceMedicaleService.class);

        try {
            espaceMedicaleService.update(id, espaceMedicale);

            mv.addAttribute("success", "Espace medicale modifie avec succes");
            mv.setView("redirect:/espacemedicale");

        } catch (Exception e) {
            mv.addAttribute("error", e.getMessage());
            mv.addAttribute("espacemedicale", espaceMedicale);
            mv.setView("espacemedicale/saisie");
        }

        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/espacemedicale/delete", method = "POST")
    public ModelAndView delete(ApplicationContext context, int id) {
        ModelAndView mv = new ModelAndView();
        espaceMedicaleService = context.getBean(EspaceMedicaleService.class);
        EspaceMedicale espaceMedicale = espaceMedicaleService.findById(id);
        try {
            espaceMedicaleService.delete(espaceMedicale);
            mv.addAttribute("success", "Espace medicale supprime avec succes");
            mv.setView("redirect:/espacemedicale");
        } catch (Exception e) {
            mv.addAttribute("error", "Erreur lors de la suppression : " + e.getMessage());
            mv.setView("redirect:/espacemedicale");
        }

        return mv;
    }
}
