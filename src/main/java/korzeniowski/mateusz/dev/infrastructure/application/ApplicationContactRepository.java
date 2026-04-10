package korzeniowski.mateusz.dev.infrastructure.application;

import korzeniowski.mateusz.dev.domain.application.entity.ApplicationContact;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ApplicationContactRepository extends JpaRepository<ApplicationContact, Long> {
}
