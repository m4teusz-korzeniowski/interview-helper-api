package korzeniowski.mateusz.dev.web.auth;

import korzeniowski.mateusz.dev.service.auth.AuthApplicationService;
import korzeniowski.mateusz.dev.web.auth.dto.AuthRequest;
import korzeniowski.mateusz.dev.web.auth.dto.AuthResponse;
import org.springframework.web.bind.annotation.RequestMapping;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthApplicationService authApplicationService;

    @PostMapping("/login")
    public AuthResponse login(@RequestBody AuthRequest request) {
        return authApplicationService.generateJwtTokenResponse(request);
    }
}

