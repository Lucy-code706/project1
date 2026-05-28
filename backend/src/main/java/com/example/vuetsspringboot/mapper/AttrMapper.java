package com.example.vuetsspringboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
// 1. 删除旧实体类导入
// import com.example.vuetsspringboot.entity.AttrEntity;
// 2. 导入新实体类 PmsBaseAttrInfo
import com.example.vuetsspringboot.entity.PmsBaseAttrInfo;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AttrMapper extends BaseMapper<PmsBaseAttrInfo> {

}