package korzeniowski.mateusz.dev.infrastructure.application;

import korzeniowski.mateusz.dev.domain.application.entity.Application;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ApplicationRepository extends JpaRepository<Application, Long> {
}
