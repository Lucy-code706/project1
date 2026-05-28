package com.example.vuetsspringboot.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * 静态资源映射配置
 * 访问路径：/static/upload/logo/spu/xxx.png
 * 本地根路径：D:/project/vue-TS/photo/
 */
@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 核心映射：匹配你的完整访问路径，直接映射到指定本地根目录
        registry.addResourceHandler("/static/upload/logo/spu/**")
                // Windows磁盘路径，必须加 file: 前缀，末尾必须加 /
                .addResourceLocations("file:D:/project/vue-TS/photo/");

        // 兼容项目内置静态资源，避免原有static目录文件失效
        registry.addResourceHandler("/static/**")
                .addResourceLocations("classpath:/static/");
    }
}