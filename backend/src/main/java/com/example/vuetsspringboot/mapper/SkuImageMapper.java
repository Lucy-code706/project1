package com.example.vuetsspringboot.mapper;

import com.example.vuetsspringboot.entity.SkuImage;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface SkuImageMapper {
    //SKU ID查询图片列表
    @Select("SELECT id, sku_id as skuId, img_url as imgUrl, img_sort as imgSort, default_img as defaultImg FROM pms_sku_image WHERE sku_id = #{skuId}")
    List<SkuImage> selectBySkuId(@Param("skuId") Long skuId);

    // 插入SKU图片
    @Insert("INSERT INTO pms_sku_image (sku_id, img_url, img_sort, default_img) " +
            "VALUES (#{skuId}, #{imgUrl}, #{imgSort}, #{defaultImg})")
    void insert(SkuImage skuImage);

    // SKU ID删除图片
    @Delete("DELETE FROM pms_sku_image WHERE sku_id = #{skuId}")
    void deleteBySkuId(@Param("skuId") Long skuId);
}