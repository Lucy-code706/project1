package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.Service.CategoryService;
import com.example.vuetsspringboot.entity.product.Category;
import com.example.vuetsspringboot.mapper.CategoryMapper;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CategoryServiceImpl extends ServiceImpl<CategoryMapper, Category> implements CategoryService {

    @Override
    public List<Category> getCategory1() {
        return lambdaQuery().eq(Category::getLevel, 1).list();
    }

    @Override
    public List<Category> getCategory2(Long category1Id) {
        return lambdaQuery()
                .eq(Category::getParentId, category1Id)
                .eq(Category::getLevel, 2)
                .list();
    }

    @Override
    public List<Category> getCategory3(Long category2Id) {
        return lambdaQuery()
                .eq(Category::getParentId, category2Id)
                .eq(Category::getLevel, 3)
                .list();
    }
}