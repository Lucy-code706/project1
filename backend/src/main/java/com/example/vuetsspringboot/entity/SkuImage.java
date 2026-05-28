package com.example.vuetsspringboot.entity;

import lombok.Data;

@Data
public class SkuImage {
    // 主键ID
    private Long id;

    // SKU ID
    private Long skuId;

    // 图片URL
    private String imgUrl;

    // 图片排序
    private Integer imgSort;

    // 是否默认图
    private Integer defaultImg;
}