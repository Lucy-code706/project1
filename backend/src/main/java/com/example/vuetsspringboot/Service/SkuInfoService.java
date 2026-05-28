package com.example.vuetsspringboot.Service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.vuetsspringboot.entity.SkuInfo;
import java.util.List;

public interface SkuInfoService extends IService<SkuInfo> {
    // 保存SKU（级联属性/图片）
    void saveSkuInfo(SkuInfo skuInfo);

    // 根据SPU ID查询SKU列表
    List<SkuInfo> findBySpuId(Long spuId);

    // 根据SPU ID批量删除SKU
    void removeBySpuId(Long spuId);

    // 查询SKU详情（含属性/图片）
    SkuInfo getSkuInfoWithAttr(Long skuId);

    //个删除SKU的方法声明
    void deleteSkuById(Long skuId);
}