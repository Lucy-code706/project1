package com.example.vuetsspringboot.entity.product;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("category")
public class Category {
    private Long id;
    private String name;
    private Long parentId;
    private Integer level;
}
