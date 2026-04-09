--liquibase formatted sql
--changeset system:init-user-table
CREATE TABLE app_user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    email VARCHAR(255),
    password VARCHAR(255)
);

--changeset system:init-application-table
CREATE TABLE application (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    company_name VARCHAR(255),
    position VARCHAR(255),
    stage VARCHAR(32),
    notes TEXT,
    CONSTRAINT fk_application_user FOREIGN KEY (user_id) REFERENCES app_user(id)
);

--changeset system:init-application-contact-table
CREATE TABLE application_contact (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    application_id BIGINT,
    name VARCHAR(255),
    notes TEXT,
    CONSTRAINT fk_application_contact_application FOREIGN KEY (application_id) REFERENCES application(id)
);

--changeset system:init-application-event-table
CREATE TABLE application_event (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    application_id BIGINT,
    type VARCHAR(32),
    begin_at DATETIME,
    notes TEXT,
    CONSTRAINT fk_application_event_application FOREIGN KEY (application_id) REFERENCES application(id)
);

