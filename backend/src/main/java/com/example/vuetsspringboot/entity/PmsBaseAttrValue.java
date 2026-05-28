package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("pms_base_attr_value")
public class PmsBaseAttrValue {
    @TableId(type = IdType.AUTO)
    private Long attrValueId;
    private String valueName;
    private Long attrId;
}
