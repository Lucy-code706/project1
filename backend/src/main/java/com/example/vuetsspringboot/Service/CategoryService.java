package com.example.vuetsspringboot.Service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.vuetsspringboot.entity.product.Category;

import java.util.List;

public interface CategoryService extends IService<Category> {
    List<Category> getCategory1();
    List<Category> getCategory2(Long category1Id);
    List<Category> getCategory3(Long category2Id);
}
