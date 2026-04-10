package korzeniowski.mateusz.dev.service.user;

import korzeniowski.mateusz.dev.domain.user.entity.User;
import korzeniowski.mateusz.dev.domain.user.exception.UserNotFoundException;
import korzeniowski.mateusz.dev.infrastructure.user.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import static java.lang.String.format;

@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {
    private final UserRepository userRepository;

    @Override
    public User findByEmail(String email) {
        return userRepository.findByEmail(email)
                .orElseThrow(() -> new UserNotFoundException(format("User with email %s not found", email)));
    }
}
