package korzeniowski.mateusz.dev.service.user;

import korzeniowski.mateusz.dev.domain.user.entity.User;

public interface UserService {
    User findByEmail(String email);
}
