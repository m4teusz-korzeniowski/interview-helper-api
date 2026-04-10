package korzeniowski.mateusz.dev.service.auth;

import korzeniowski.mateusz.dev.domain.user.entity.User;
import korzeniowski.mateusz.dev.domain.user.exception.UserNotFoundException;
import korzeniowski.mateusz.dev.security.adapter.UserPrincipal;
import korzeniowski.mateusz.dev.service.user.UserService;
import lombok.RequiredArgsConstructor;
import org.jspecify.annotations.NullMarked;
import org.springframework.context.annotation.Primary;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
@Primary
public class CustomUserDetailsService implements UserDetailsService {

    private final UserService userService;

    @Override
    @NullMarked
    public UserPrincipal loadUserByUsername(String email) throws UsernameNotFoundException {
        try {
            User user = userService.findByEmail(email);
            return new UserPrincipal(user);
        } catch (UserNotFoundException exception) {
            throw new UsernameNotFoundException(exception.getMessage(), exception);
        }
    }
}
