package korzeniowski.mateusz.dev.service.auth;

import korzeniowski.mateusz.dev.web.auth.dto.AuthRequest;
import korzeniowski.mateusz.dev.web.auth.dto.AuthResponse;

public interface AuthApplicationService {
    AuthResponse generateJwtTokenResponse(AuthRequest request);
}
