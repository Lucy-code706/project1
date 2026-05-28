package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("pms_sku_attr_value")
public class SkuAttrValue {
    @TableId(type = IdType.AUTO)
    private Long id;

    private Long skuId;
    private Long attrId;
    private Long valueId;

    private String attrName;
    private String valueName;
}