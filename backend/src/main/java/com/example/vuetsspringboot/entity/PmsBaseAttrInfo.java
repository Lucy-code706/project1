package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.util.List;

@Data
@TableName("pms_base_attr_info")
public class PmsBaseAttrInfo {
    @TableId(type = IdType.AUTO)
    private Long attrId;       // 属性ID
    private String attrName;   // 属性名称
    private Long category3Id;  // 三级分类ID
    @TableField(exist = false)
    private Integer categoryLevel; // 分类层级

    @TableField(exist = false)
    private List<PmsBaseAttrValue> attrValueList;
}