package com.example.vuetsspringboot.controller.admin.product;

import com.example.vuetsspringboot.Service.CategoryService;
import com.example.vuetsspringboot.common.Result;
import com.example.vuetsspringboot.entity.product.Category;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/admin/product")
public class CategoryController {
    @Autowired
    private CategoryService categoryService;

    @GetMapping("/getCategory1")
    public Result<List<Category>> getCategory1() {
        List<Category> list = categoryService.getCategory1();
        return Result.ok(list);
    }

    @GetMapping("/getCategory2/{category1Id}")
    public Result<List<Category>> getCategory2(@PathVariable Long category1Id) {
        List<Category> list = categoryService.getCategory2(category1Id);
        return Result.ok(list);
    }

    @GetMapping("/getCategory3/{category2Id}")
    public Result<List<Category>> getCategory3(@PathVariable Long category2Id) {
        List<Category> list = categoryService.getCategory3(category2Id);
        return Result.ok(list);
    }
}
