package korzeniowski.mateusz.dev.domain.application.entity;

import korzeniowski.mateusz.dev.domain.application.constant.ApplicationStage;
import korzeniowski.mateusz.dev.domain.user.entity.User;

public class Application {
    private Long id;
    private User user;
    private String companyName;
    private String position;
    private ApplicationStage stage;
    private String notes;
}
