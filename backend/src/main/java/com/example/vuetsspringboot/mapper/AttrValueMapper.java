package com.example.vuetsspringboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
// 1. 新增PmsBaseAttrValue的导入语句
import com.example.vuetsspringboot.entity.PmsBaseAttrValue;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;


@Mapper
public interface AttrValueMapper extends BaseMapper<PmsBaseAttrValue> {
    @Delete("DELETE FROM pms_base_attr_value WHERE attr_id = #{attrId}")
    void deleteByAttrId(@Param("attrId") Long attrId);
}