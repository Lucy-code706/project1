package com.example.vuetsspringboot;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.example.vuetsspringboot.mapper")
public class VueTsSpringbootApplication {
    public static void main(String[] args) {
        SpringApplication.run(VueTsSpringbootApplication.class, args);
    }
}