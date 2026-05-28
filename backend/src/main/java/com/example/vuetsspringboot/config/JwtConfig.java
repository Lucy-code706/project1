package com.example.vuetsspringboot.config;
//    jwt配置与token相关
import org.springframework.context.annotation.Configuration;
@Configuration
public class JwtConfig {
    // JWT签名密钥
    public static final String SECRET_KEY = "VUE-ts-springboot-2026-1-18-123456";
    // Token过期时间为3天
    public static final long EXPIRE_TIME = 3 * 24 * 60 * 60 * 1000;
}
