package gestionmed.controller;

import mg.core.annotation.Authenticate;
import mg.core.annotation.Controller;
import mg.core.annotation.UrlMapping;
import mg.core.model.ModelAndView;

@Controller
public class HomeController {
    @UrlMapping(path = "/")
    public ModelAndView login() {
        ModelAndView mv = new ModelAndView();
        mv.setView("login");
        return mv;
    }

    @UrlMapping(path = "/home")
    @Authenticate
    public ModelAndView home() {
        ModelAndView mv = new ModelAndView();
        mv.setView("home");
        return mv;
    }
}
