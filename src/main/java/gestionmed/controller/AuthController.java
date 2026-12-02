package gestionmed.controller;

import org.springframework.context.ApplicationContext;

import gestionmed.entity.User;
import gestionmed.service.user.UserService;
import mg.core.annotation.Authenticate;
import mg.core.annotation.Controller;
import mg.core.annotation.UrlMapping;
import mg.core.model.ModelAndView;
import mg.core.model.SSession;

@Controller
public class AuthController {
    public UserService userService;

    @UrlMapping(path = "/login", method = "POST")
    public ModelAndView processLogin(ApplicationContext context, String email, String password, SSession session) {
        ModelAndView mv = new ModelAndView();

        userService = context.getBean((UserService.class));

        User user = userService.findByEmail(email);

        if (user != null
                && user.getEmail().equals(email)
                && user.getPassword().equals(password)) {

            session.setAttribute("user", user.getEmail());
            session.setAttribute("role", user.getRole().name());

            mv.setView("home");
            return mv;
        }

        mv.setView("login");
        mv.getModel().put("error", "Identifiants invalides. Veuillez réessayer.");

        return mv;
    }

    @Authenticate
    @UrlMapping(path = "/logout")
    public ModelAndView logout(SSession session) {
        ModelAndView mv = new ModelAndView();
        session.removeAttribute("user");
        session.removeAttribute("role");
        mv.setView("login");
        return mv;
    }
}
