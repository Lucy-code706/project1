package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.Service.SpuImageService;
import com.example.vuetsspringboot.entity.product.SpuImage;
import com.example.vuetsspringboot.mapper.SpuImageMapper;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class SpuImageServiceImpl extends ServiceImpl<SpuImageMapper, SpuImage> implements SpuImageService {
    @Override
    public List<SpuImage> getImagesBySpuId(Long spuId){
        LambdaQueryWrapper<SpuImage> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(SpuImage::getSpuId,spuId)
                .orderByAsc(SpuImage::getSort);
        return this.list(wrapper);
    }
}
