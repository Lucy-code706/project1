package com.example.vuetsspringboot.entity.product;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField; // 新增：导入TableField注解
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 品牌实体类，映射base_trademark表
 */
@Data
@TableName("base_trademark") // 严格对应数据库表名
public class Trademark {

    @TableId(type = IdType.AUTO)
    private Long id;


    @TableField("tm_name")
    private String tmName;


    @TableField("logo_url")
    private String logoUrl;
}