package com.example.vuetsspringboot.Service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.vuetsspringboot.entity.PmsSpuInfo;
import java.util.List;

public interface SpuInfoService extends IService<PmsSpuInfo> {
    // 根据三级分类ID查SPU列表
    List<PmsSpuInfo> getSpuListByCategory3Id(Long category3Id);

    // 根据SPU ID查销售属性列表
    List<PmsSpuInfo.SpuSaleAttr> getSaleAttrBySpuId(Long spuId);
}