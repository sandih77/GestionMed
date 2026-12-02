package gestionmed.service.user;

import org.springframework.stereotype.Service;

import gestionmed.entity.User;
import gestionmed.repository.UserRepository;

@Service
public class UserService {
    private final UserRepository userRepository;

    public UserService(UserRepository u) {
        this.userRepository = u;
    }

    public User findByEmail(String email) {
        return this.userRepository.findByEmail(email);
    }
}
