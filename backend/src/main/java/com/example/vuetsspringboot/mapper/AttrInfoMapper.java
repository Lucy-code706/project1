package com.example.vuetsspringboot.mapper;

import com.example.vuetsspringboot.vo.AttrInfoVo;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface AttrInfoMapper {
    Integer checkCategoryLevel(@Param("category1Id") Long category1Id,
                               @Param("category2Id") Long category2Id,
                               @Param("category3Id") Long category3Id);;

    List<AttrInfoVo> getAttrInfoByCategory3Id(@Param("category3Id") Long category3Id);
}
