package korzeniowski.mateusz.dev.domain.application.entity;

import korzeniowski.mateusz.dev.domain.application.constant.EventType;

import java.time.LocalDateTime;

public class ApplicationEvent {
    private Application application;
    private EventType type;
    private LocalDateTime beginAt;
    private String notes;
}
