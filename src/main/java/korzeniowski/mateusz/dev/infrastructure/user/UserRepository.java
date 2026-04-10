package korzeniowski.mateusz.dev.infrastructure.user;

import korzeniowski.mateusz.dev.domain.user.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserRepository extends JpaRepository<User, Long> {
}
