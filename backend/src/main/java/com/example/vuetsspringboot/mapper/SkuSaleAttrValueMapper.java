package com.example.vuetsspringboot.mapper;

import com.example.vuetsspringboot.entity.SkuSaleAttrValue;
import org.apache.ibatis.annotations.Delete;  // 新增：导入Delete注解
import org.apache.ibatis.annotations.Insert;  // 新增：导入Insert注解
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface SkuSaleAttrValueMapper {
    // 插入销售属性值
    @Insert("INSERT INTO pms_sku_sale_attr_value (sku_id, sale_attr_id, sale_attr_value_id) " +
            "VALUES (#{skuId}, #{saleAttrId}, #{saleAttrValueId})")
    void insert(SkuSaleAttrValue skuSaleAttrValue);

    //按skuId删除销售属性值
    @Delete("DELETE FROM pms_sku_sale_attr_value WHERE sku_id = #{skuId}")
    void deleteBySkuId(@Param("skuId") Long skuId);

    // 基础查询
    @Select("SELECT sku_id as skuId, sale_attr_id as saleAttrId, sale_attr_value_id as saleAttrValueId FROM pms_sku_sale_attr_value WHERE sku_id = #{skuId}")
    List<SkuSaleAttrValue> selectBySkuId(@Param("skuId") Long skuId);

    @Select("SELECT " +
            "  ssv.sku_id as skuId, " +
            "  ssv.sale_attr_id as saleAttrId, " +
            "  ssv.sale_attr_value_id as saleAttrValueId, " +
            "  IFNULL(sav.sale_attr_value_name, '') as saleAttrValueName " +
            "FROM pms_sku_sale_attr_value ssv " +
            "LEFT JOIN pms_sale_attr_value sav ON ssv.sale_attr_value_id = sav.id " +
            "WHERE ssv.sku_id = #{skuId}")
    List<SkuSaleAttrValue> selectBySkuIdWithName(@Param("skuId") Long skuId);
}