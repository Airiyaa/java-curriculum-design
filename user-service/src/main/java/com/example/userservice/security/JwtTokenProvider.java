package com.example.userservice.security;

import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.util.*;

/**
 * JWT 工具类
 * 说明：负责 JWT 的生成、解析与校验。
 */
@Component
public class JwtTokenProvider {

    private final SecretKey secretKey;

    @Value("${jwt.expiration-seconds}")
    private long expirationSeconds;

    public JwtTokenProvider(@Value("${jwt.secret}") String secret) {
        this.secretKey = Keys.hmacShaKeyFor(secret.getBytes());
    }

    /**
     * 生成 JWT Token
     * @param username 用户名
     * @param userId 用户ID
     * @return token 字符串
     */
    public String generateToken(String username, Long userId) {
        Date now = new Date();
        Date expiryDate = new Date(now.getTime() + expirationSeconds * 1000);

        return Jwts.builder()
                .setSubject(username)
                .claim("userId", userId)
                .setIssuedAt(now)
                .setExpiration(expiryDate)
                .signWith(secretKey, SignatureAlgorithm.HS256)
                .compact();
    }

    /**
     * 根据 Token 获取认证信息
     * @param token JWT 字符串
     * @return Authentication 认证对象
     */
    public Authentication getAuthentication(String token) {
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(secretKey)
                .build()
                .parseClaimsJws(token)
                .getBody();

        String username = claims.getSubject();
        Long userId = claims.get("userId", Long.class);

        // 创建简单的认证对象，包含用户名和用户ID
        // 注意：这里没有角色信息，如果需要可以扩展
        List<SimpleGrantedAuthority> authorities = Collections.emptyList();

        return new UsernamePasswordAuthenticationToken(username, userId, authorities);
    }

    /**
     * 校验 Token 是否有效
     * @param token JWT 字符串
     * @return 是否有效
     */
    public boolean validateToken(String token) {
        try {
            Jwts.parserBuilder()
                    .setSigningKey(secretKey)
                    .build()
                    .parseClaimsJws(token);
            return true;
        } catch (ExpiredJwtException e) {
            // Token 已过期
            return false;
        } catch (UnsupportedJwtException | MalformedJwtException | SignatureException | IllegalArgumentException e) {
            // Token 格式错误或签名无效
            return false;
        }
    }

    /**
     * 获取过期秒数
     * @return 过期时间（秒）
     */
    public long getExpirationSeconds() {
        return expirationSeconds;
    }

    /**
     * 获取过期秒数（别名方法）
     * @return 过期时间（秒）
     */
    public long getExpirationInSeconds() {
        return expirationSeconds;
    }

    /**
     * 从Token中获取用户名
     * @param token JWT字符串
     * @return 用户名
     */
    public String getUsernameFromToken(String token) {
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(secretKey)
                .build()
                .parseClaimsJws(token)
                .getBody();
        return claims.getSubject();
    }

    /**
     * 从Token中获取用户ID
     * @param token JWT字符串
     * @return 用户ID
     */
    public Long getUserIdFromToken(String token) {
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(secretKey)
                .build()
                .parseClaimsJws(token)
                .getBody();
        return claims.get("userId", Long.class);
    }
}
