--liquibase formatted sql
--changeset mkorzeniowski:create-app-user-table
CREATE TABLE app_user
(
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(64) NOT NULL,
    last_name  VARCHAR(64),
    email      VARCHAR(64) NOT NULL,
    password   VARCHAR(255)
);

--changeset mkorzeniowski:create-application-table
CREATE TABLE application
(
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id      BIGINT NOT NULL,
    company_name VARCHAR(255),
    position     VARCHAR(255),
    stage        VARCHAR(64),
    notes        TEXT,
    CONSTRAINT fk_application_user FOREIGN KEY (user_id) REFERENCES app_user (id)
);

--changeset mkorzeniowski:create-application-contact-table
CREATE TABLE application_contact
(
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    application_id BIGINT NOT NULL,
    name           VARCHAR(255),
    notes          TEXT,
    CONSTRAINT fk_application_contact_application FOREIGN KEY (application_id) REFERENCES application (id)
);

--changeset mkorzeniowski:create-application-event-table
CREATE TABLE application_event
(
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    application_id BIGINT NOT NULL,
    type           VARCHAR(64),
    begin_at       DATETIME,
    notes          TEXT,
    CONSTRAINT fk_application_event_application FOREIGN KEY (application_id) REFERENCES application (id)
);
