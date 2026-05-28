package com.example.vuetsspringboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.vuetsspringboot.entity.product.SpuImage;
import org.apache.ibatis.annotations.Mapper;

//图片访问数据层
@Mapper
public interface SpuImageMapper extends BaseMapper<SpuImage> {
}
