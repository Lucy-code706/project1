package com.example.vuetsspringboot.mapper;

import com.example.vuetsspringboot.entity.SkuAttrValue;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;

@Mapper
public interface SkuAttrValueMapper {
    @Insert("INSERT INTO pms_sku_attr_value (sku_id, attr_id, value_id) VALUES (#{skuId}, #{attrId}, #{valueId})")
    void insert(SkuAttrValue skuAttrValue);

    @Delete("DELETE FROM pms_sku_attr_value WHERE sku_id = #{skuId}")
    void deleteBySkuId(@Param("skuId") Long skuId);

    @Select("SELECT id, sku_id as skuId, attr_id as attrId, value_id as valueId FROM pms_sku_attr_value WHERE sku_id = #{skuId}")
    List<SkuAttrValue> selectBySkuId(@Param("skuId") Long skuId);

    //关联查询属性名称
    @Select("SELECT " +
            "  sav.id, " +
            "  sav.sku_id as skuId, " +
            "  sav.attr_id as attrId, " +
            "  sav.value_id as valueId, " +
            "  a.attr_name as attrName, " +
            "  av.value_name as valueName   " +
            "FROM pms_sku_attr_value sav " +
            "LEFT JOIN pms_attr a ON sav.attr_id = a.id " +
            "LEFT JOIN pms_attr_value av ON sav.value_id = av.id " +
            "WHERE sav.sku_id = #{skuId}")
    List<SkuAttrValue> selectBySkuIdWithName(@Param("skuId") Long skuId);
}