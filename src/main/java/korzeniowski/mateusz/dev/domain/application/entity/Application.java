package korzeniowski.mateusz.dev.domain.application.entity;

import jakarta.persistence.*;
import korzeniowski.mateusz.dev.domain.application.constant.ApplicationStage;
import korzeniowski.mateusz.dev.domain.user.entity.AppUser;

@Entity
@Table(name = "application")
public class Application {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @ManyToOne
    @JoinColumn(name = "app_user_id")
    private AppUser user;

    @Column(name = "company_name")
    private String companyName;

    @Column(name = "position")
    private String position;

    @Enumerated(EnumType.STRING)
    @Column(name = "stage")
    private ApplicationStage stage;

    @Column(name = "notes")
    private String notes;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Application that = (Application) o;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return id != null ? id.hashCode() : 0;
    }
}
