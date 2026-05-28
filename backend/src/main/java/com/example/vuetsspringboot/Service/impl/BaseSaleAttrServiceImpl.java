package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.entity.BaseSaleAttr;
import com.example.vuetsspringboot.mapper.BaseSaleAttrMapper;
import com.example.vuetsspringboot.Service.BaseSaleAttrService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BaseSaleAttrServiceImpl extends ServiceImpl<BaseSaleAttrMapper, BaseSaleAttr> implements BaseSaleAttrService {

    @Override
    public List<BaseSaleAttr> getBaseSaleAttrList() {
        // 构建查询条件：按sort升序排序
        LambdaQueryWrapper<BaseSaleAttr> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByAsc(BaseSaleAttr::getSort);
        // 查询所有数据并返回
        return this.list(wrapper);
    }
}