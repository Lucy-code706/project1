package com.example.vuetsspringboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.vuetsspringboot.entity.SkuInfo;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface SkuInfoMapper extends BaseMapper<SkuInfo> {
    // 根据spuId查询该SPU下所有SKU列表
    @Select("SELECT * FROM pms_sku_info WHERE spu_id = #{spuId}")
    List<SkuInfo> selectBySpuId(@Param("spuId") Long spuId);

    //删除SKU关联的平台属性值
    @Delete("DELETE FROM pms_sku_attr_value WHERE sku_id = #{skuId}")
    void deleteSkuAttrValueBySkuId(@Param("skuId") Long skuId);

    //删除SKU关联的销售属性值
    @Delete("DELETE FROM pms_sku_sale_attr_value WHERE sku_id = #{skuId}")
    void deleteSkuSaleAttrValueBySkuId(@Param("skuId") Long skuId);

    //删除SKU关联的图片
    @Delete("DELETE FROM pms_sku_image WHERE sku_id = #{skuId}")
    void deleteSkuImageBySkuId(@Param("skuId") Long skuId);

}