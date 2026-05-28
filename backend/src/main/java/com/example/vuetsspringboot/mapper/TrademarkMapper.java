package com.example.vuetsspringboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.vuetsspringboot.entity.product.Trademark;
import org.apache.ibatis.annotations.Mapper;

/**
 * 品牌Mapper，数据访问层
 */
@Mapper
public interface TrademarkMapper extends BaseMapper<Trademark> {
}