package com.example.vuetsspringboot.utils;

import com.example.vuetsspringboot.config.JwtConfig;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import javax.crypto.SecretKey;
import java.util.Date;

//JWT工具类：生成token，校验token，解析token（适配 JJWT 0.12.5）
public class JwtUtil {
    // 生成Token
    public static String generateToken(String username) {
        Date expireDate = new Date(System.currentTimeMillis() + JwtConfig.EXPIRE_TIME);
        SecretKey secretKey = Keys.hmacShaKeyFor(JwtConfig.SECRET_KEY.getBytes());

        return Jwts.builder()
                .subject(username)
                .expiration(expireDate)
                .signWith(secretKey, Jwts.SIG.HS256)
                .compact();
    }

    // 校验Token是否有效
    public static boolean validateToken(String token) {
        try {
            SecretKey secretKey = Keys.hmacShaKeyFor(JwtConfig.SECRET_KEY.getBytes());
            Jwts.parser()
                    .verifyWith(secretKey)
                    .build()
                    .parseSignedClaims(token);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    // 从Token中解析出用户名
    public static String getUsernameFromToken(String token) {
        SecretKey secretKey = Keys.hmacShaKeyFor(JwtConfig.SECRET_KEY.getBytes());
        Claims claims = Jwts.parser()
                .verifyWith(secretKey)
                .build()
                .parseSignedClaims(token)
                .getPayload();
        return claims.getSubject();
    }
}