package com.smartshopping.security;
import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import javax.crypto.SecretKey;
import java.util.Date;
@Component
public class JwtUtil {
    @Value("${jwt.secret}") private String secret;
    @Value("${jwt.expiration}") private Long expiration;
    private SecretKey getSigningKey() { return Keys.hmacShaKeyFor(secret.getBytes()); }
    public String generateToken(String email, boolean rememberMe) { 
        long actualExpiration = rememberMe ? expiration * 30 : expiration;
        return Jwts.builder().setSubject(email).setIssuedAt(new Date()).setExpiration(new Date(System.currentTimeMillis() + actualExpiration)).signWith(getSigningKey(), SignatureAlgorithm.HS256).compact(); 
    }
    public String extractEmail(String token) { return Jwts.parserBuilder().setSigningKey(getSigningKey()).build().parseClaimsJws(token).getBody().getSubject(); }
    public boolean validateToken(String token) { try { Jwts.parserBuilder().setSigningKey(getSigningKey()).build().parseClaimsJws(token); return true; } catch (JwtException e) { return false; } }
}
