package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.example.vuetsspringboot.handler.SpuImageListTypeHandler;
import lombok.Data;
import java.util.List;

@Data
@TableName(value = "pms_spu_info", autoResultMap = true)
public class PmsSpuInfo {
    @TableId(type = IdType.AUTO)
    private Long id;

    @TableField("spuName")
    private String spuName;

    private String description;

    @TableField("category3Id")
    private Long category3Id;

    @TableField("tmId")
    private Long tmId;

    @TableField(value = "spuSaleAttrList", typeHandler = com.baomidou.mybatisplus.extension.handlers.JacksonTypeHandler.class)
    private List<SpuSaleAttr> spuSaleAttrList;

    @TableField(value = "spuImageList", typeHandler = SpuImageListTypeHandler.class)
    private List<String> spuImageList;

    @Data
    public static class SpuSaleAttr {
        private String saleAttrName;
        private List<String> saleAttrValueList;
    }
}