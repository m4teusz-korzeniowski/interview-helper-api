package korzeniowski.mateusz.dev.infrastructure.application;

import korzeniowski.mateusz.dev.domain.application.entity.ApplicationEvent;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ApplicationEventRepository extends JpaRepository<ApplicationEvent, Long> {
}
