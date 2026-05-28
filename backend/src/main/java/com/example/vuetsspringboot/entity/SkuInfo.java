package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.math.BigDecimal;
import java.util.List;

@Data
@TableName("pms_sku_info")
public class SkuInfo {
    /** 主键ID */
    private Long id;
    /** SKU名称 */
    private String skuName;
    /** 价格 */
    private BigDecimal price;
    /** 重量 */
    private String weight;
    /** 关联SPU ID */
    private Long spuId;
    /** 关联品牌ID */
    private Long tmId;
    /** 关联三级分类ID */
    private Long category3Id;
    /** SKU描述 */
    private String skuDesc;
    /** SKU默认图片 */
    private String skuDefaultImg;
    /** 上架状态（0-下架 1-上架） */
    private Integer isSale;

    /** 平台属性列表（非数据库字段） */
    @TableField(exist = false)
    private List<SkuAttrValue> skuAttrValueList;

    /** 销售属性列表（非数据库字段） */
    @TableField(exist = false)
    private List<SkuSaleAttrValue> skuSaleAttrValueList;

    /** 商品图片列表（非数据库字段） */
    @TableField(exist = false)
    private List<SkuImage> skuImageList;
}