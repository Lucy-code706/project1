package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField; // 新增这个导入
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.List;

@Data
@TableName("pms_base_attr_info")
public class AttrEntity {
    @TableId(type = IdType.AUTO)
    private Long attrId;
    private String attrName;
    private Long category3Id;

    @TableField(exist = false)
    private List<AttrValueEntity> attrValueList;
}