package korzeniowski.mateusz.dev.service.auth;


import com.auth0.jwt.JWT;
import com.auth0.jwt.algorithms.Algorithm;
import com.auth0.jwt.exceptions.JWTVerificationException;
import com.auth0.jwt.interfaces.DecodedJWT;
import com.auth0.jwt.interfaces.JWTVerifier;
import org.springframework.stereotype.Service;

import java.util.Date;

@Service
public class JwtServiceImpl implements JwtService {
    private static final String SECRET = "Zm9yX2Rldl9wdXJwb3NlX2p3dF9zZWNyZXRfa2V5X2NoYW5nZV9pdA==";
    private static final long EXPIRATION_MS = 1000L * 60 * 60; // 1h

    private final Algorithm algorithm;
    private final JWTVerifier verifier;

    public JwtServiceImpl() {
        byte[] secretBytes = java.util.Base64.getDecoder().decode(SECRET);
        this.algorithm = Algorithm.HMAC256(secretBytes);
        this.verifier = JWT.require(algorithm).build();
    }

    @Override
    public String generateToken(String email) {
        Date now = new Date();
        Date expiry = new Date(now.getTime() + EXPIRATION_MS);

        return JWT.create()
                .withSubject(email)
                .withIssuedAt(now)
                .withExpiresAt(expiry)
                .sign(algorithm);
    }

    @Override
    public String extractEmail(String token) {
        DecodedJWT decoded = verifier.verify(token);
        return decoded.getSubject();
    }

    @Override
    public boolean isTokenValid(String token, String email) {
        try {
            DecodedJWT decoded = verifier.verify(token);
            boolean notExpired = decoded.getExpiresAt().after(new Date());
            return notExpired && decoded.getSubject().equals(email);
        } catch (JWTVerificationException e) {
            return false;
        }
    }
}
