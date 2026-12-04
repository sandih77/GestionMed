package gestionmed.controller;

import org.springframework.context.ApplicationContext;

import gestionmed.entity.Patient;
import gestionmed.request.PatientForm;
import gestionmed.service.patient.PatientService;
import mg.core.annotation.Authenticate;
import mg.core.annotation.Controller;
import mg.core.annotation.JsonResponse;
import mg.core.annotation.Role;
import mg.core.annotation.UrlMapping;
import mg.core.model.ModelAndView;

@Controller
public class PatientController {

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/patient")
    public ModelAndView listPatient(ApplicationContext context) {

        ModelAndView mv = new ModelAndView();

        PatientService patientService = context.getBean(PatientService.class);

        mv.addAttribute("patients", patientService.findAll());

        mv.setView("patient/liste");

        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/patient/nouveau")
    public ModelAndView showPatientForm() {

        ModelAndView mv = new ModelAndView();

        mv.addAttribute("patientForm", new PatientForm());
        mv.addAttribute("patient", null);

        mv.setView("patient/saisie");

        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/patient/register", method = "POST")
    public ModelAndView register(
            ApplicationContext context,
            PatientForm patientForm) {

        ModelAndView mv = new ModelAndView();

        PatientService patientService = context.getBean(PatientService.class);

        try {

            patientService.register(patientForm);

            mv.addAttribute("patients", patientService.findAll());

            mv.addAttribute("success", "Patient enregistré avec succès.");

            mv.setView("patient/liste");

        } catch (Exception e) {

            mv.getModel().put("error", e.getMessage());

            mv.getModel().put("patientForm", patientForm);

            mv.setView("patient/saisie");
        }

        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/patient/modifier")
    public ModelAndView edit(
            ApplicationContext context,
            int id) {

        ModelAndView mv = new ModelAndView();

        PatientService patientService = context.getBean(PatientService.class);

        Patient patient = patientService.findById(id);

        if (patient == null) {
            mv.addAttribute("error", "Patient introuvable.");
            mv.addAttribute("patients", patientService.findAll());
            mv.setView("patient/liste");
            return mv;
        }

        PatientForm form = new PatientForm();

        form.setNom(patient.getNom());
        form.setPrenom(patient.getPrenom());
        form.setDateNaissance(patient.getDateNaissance());
        form.setGenre(patient.getGenre().name());
        form.setTelephone(patient.getTelephone());
        form.setEmail(patient.getUser().getEmail());
        form.setAdresse(patient.getAdresse());
        form.setCodePostal(patient.getCodePostal());
        form.setVille(patient.getVille());
        form.setGroupeSanguin(patient.getGroupeSanguin());

        mv.addAttribute("patientForm", form);
        mv.addAttribute("patient", patient);

        mv.setView("patient/saisie");

        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/patient/update", method = "POST")
    public ModelAndView update(
            ApplicationContext context,
            int id,
            PatientForm patientForm) {

        ModelAndView mv = new ModelAndView();

        PatientService patientService = context.getBean(PatientService.class);

        try {

            patientService.update(id, patientForm);

            mv.addAttribute("patients", patientService.findAll());
            mv.addAttribute("success", "Patient modifié avec succès.");

            mv.setView("patient/liste");

        } catch (Exception e) {

            mv.addAttribute("error", e.getMessage());
            mv.addAttribute("patientForm", patientForm);

            mv.setView("patient/saisie");
        }

        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/patient/delete", method = "POST")
    public ModelAndView delete(
            ApplicationContext context,
            jakarta.servlet.http.HttpServletRequest request) {

        ModelAndView mv = new ModelAndView();

        PatientService patientService = context.getBean(PatientService.class);

        try {

            Integer id = Integer.valueOf(request.getParameter("id"));

            patientService.delete(id);

            mv.addAttribute("patients", patientService.findAll());

            mv.addAttribute("success", "Patient supprimé avec succès.");

            mv.setView("patient/liste");

        } catch (Exception e) {

            mv.addAttribute("error", e.getMessage());

            mv.addAttribute("patients", patientService.findAll());

            mv.setView("patient/liste");
        }

        return mv;
    }

    @Authenticate
    @Role({ "ADMIN" })
    @UrlMapping(path = "/patient/fiche")
    public ModelAndView details(
            ApplicationContext context,
            jakarta.servlet.http.HttpServletRequest request) {

        ModelAndView mv = new ModelAndView();

        PatientService patientService = context.getBean(PatientService.class);

        try {

            Integer id = Integer.valueOf(request.getParameter("id"));

            Patient patient = patientService.findById(id);

            if (patient == null) {
                mv.addAttribute("error", "Patient introuvable.");
                mv.addAttribute("patients", patientService.findAll());
                mv.setView("patient/liste");
                return mv;
            }

            mv.addAttribute("patient", patient);

            mv.setView("patient/fiche");

        } catch (Exception e) {

            mv.addAttribute("error", "Identifiant du patient invalide.");
            mv.addAttribute("patients", patientService.findAll());

            mv.setView("patient/liste");
        }

        return mv;
    }

    @JsonResponse
    @UrlMapping(path = "/api/patient/list")
    public Object findAllPatient(ApplicationContext context) {
        PatientService patientService = context.getBean(PatientService.class);
        return patientService.findAll();
    }

    @JsonResponse
    @UrlMapping(path = "/api/patient/fiche")
    public Object findByIdPatient(ApplicationContext context, int id) {
        PatientService patientService = context.getBean(PatientService.class);
        return patientService.findById(id);
    }
}