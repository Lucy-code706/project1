package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("base_sale_attr")
public class BaseSaleAttr {
    // 主键自增
    @TableId(type = IdType.AUTO)
    private Long id;

    // 数据库字段映射
    @TableField("sale_attr_name")
    private String saleAttrName;

    // 排序字段
    private Integer sort;
}