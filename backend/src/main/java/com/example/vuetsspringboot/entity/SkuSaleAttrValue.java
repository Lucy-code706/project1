package com.example.vuetsspringboot.entity;

import lombok.Data;

@Data
public class SkuSaleAttrValue{
    private Long id;
    private Long skuId;
    private Long saleAttrId;
    private Long saleAttrValueId;
    private String saleAttrValueName;
}
