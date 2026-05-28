package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.entity.PmsSpuInfo;
import com.example.vuetsspringboot.mapper.PmsSpuInfoMapper;
import com.example.vuetsspringboot.Service.SpuInfoService;
import org.springframework.stereotype.Service;
import jakarta.annotation.Resource;
import java.util.List;

@Service
public class SpuInfoServiceImpl extends ServiceImpl<PmsSpuInfoMapper, PmsSpuInfo> implements SpuInfoService {

    @Resource
    private PmsSpuInfoMapper spuInfoMapper;

    //根据三级分类ID查SPU列表
    @Override
    public List<PmsSpuInfo> getSpuListByCategory3Id(Long category3Id) {
        LambdaQueryWrapper<PmsSpuInfo> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(PmsSpuInfo::getCategory3Id, category3Id);
        return spuInfoMapper.selectList(wrapper);
    }

    // 根据SPU ID查销售属性列表
    @Override
    public List<PmsSpuInfo.SpuSaleAttr> getSaleAttrBySpuId(Long spuId) {
        PmsSpuInfo spuInfo = spuInfoMapper.selectById(spuId);
        return spuInfo != null ? spuInfo.getSpuSaleAttrList() : null;
    }
}