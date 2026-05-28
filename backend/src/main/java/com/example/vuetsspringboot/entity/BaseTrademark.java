package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("base_trademark")
public class BaseTrademark {
    @TableId(type = IdType.AUTO)
    private Integer id;
    private String tmName;
    private String logoUrl;
}