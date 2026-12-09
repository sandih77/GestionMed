
package gestionmed.service.patient;

import gestionmed.entity.Patient;
import gestionmed.entity.User;
import gestionmed.entity.User.RoleUser;
import gestionmed.repository.PatientRepository;
import gestionmed.repository.UserRepository;
import gestionmed.request.PatientForm;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
public class PatientService {

    private final PatientRepository patientRepository;
    private final UserRepository userRepository;

    public PatientService(
            PatientRepository patientRepository,
            UserRepository userRepository) {
        this.patientRepository = patientRepository;
        this.userRepository = userRepository;
    }

    @Transactional(readOnly = true)
    public List<Patient> findAll() {
        return patientRepository.findAll();
    }

    @Transactional
    public Patient register(PatientForm form) {
        if (userRepository.existsByEmail(form.getEmail())) {
            throw new RuntimeException("Cet email est déjà utilisé.");
        }

        User user = new User();
        user.setEmail(form.getEmail().trim());
        user.setPassword(form.getPassword());
        user.setRole(RoleUser.PATIENT);

        user = userRepository.save(user);

        Patient patient = new Patient();

        patient.setNom(form.getNom().trim());
        patient.setPrenom(form.getPrenom().trim());
        patient.setDateNaissance(form.getDateNaissance());
        patient.setGenre(
                Patient.Genre.valueOf(form.getGenre()));
        patient.setTelephone(form.getTelephone().trim());
        patient.setAdresse(form.getAdresse());
        patient.setCodePostal(form.getCodePostal());
        patient.setVille(form.getVille());
        patient.setGroupeSanguin(form.getGroupeSanguin());

        patient.setUser(user);

        patient = patientRepository.saveAndFlush(patient);

        String datePart = LocalDate.now()
                .format(DateTimeFormatter.ofPattern("yyyyMMdd"));

        String numero = String.format(
                "PAT-%s-%05d",
                datePart,
                patient.getId());

        patient.setNumeroIdentification(numero);

        return patientRepository.save(patient);
    }

    public Patient findById(Integer id) {
        return this.patientRepository.findById(id).orElse(null);
    }

    @Transactional
    public Patient update(Integer id, PatientForm form) {

        Patient patient = patientRepository.findById(id)
                .orElseThrow(() -> new RuntimeException(
                        "Patient introuvable."));

        patient.setNom(form.getNom().trim());
        patient.setPrenom(form.getPrenom().trim());
        patient.setDateNaissance(form.getDateNaissance());

        patient.setGenre(
                Patient.Genre.valueOf(form.getGenre()));

        patient.setTelephone(form.getTelephone().trim());
        patient.setAdresse(form.getAdresse());
        patient.setCodePostal(form.getCodePostal());
        patient.setVille(form.getVille());
        patient.setGroupeSanguin(form.getGroupeSanguin());

        return patientRepository.save(patient);
    }

    @Transactional
    public void delete(Patient patientToRemove) {

        Patient patient = patientRepository.findById(patientToRemove.getId())
                .orElseThrow(() -> new RuntimeException(
                        "Patient introuvable."));

        patientRepository.delete(patient);
    }
}
