package com.example.vuetsspringboot.Service;

import com.baomidou.mybatisplus.extension.service.IService;
// 修正导入路径，添加 product 子包
import com.example.vuetsspringboot.entity.product.SpuImage;
import java.util.List;

public interface SpuImageService extends IService<SpuImage> {
    List<SpuImage> getImagesBySpuId(Long spuId);
}