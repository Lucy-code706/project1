package com.example.vuetsspringboot.controller;

import com.example.vuetsspringboot.entity.BaseSaleAttr;
import com.example.vuetsspringboot.common.Result;
import com.example.vuetsspringboot.Service.BaseSaleAttrService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/admin/product")
public class BaseSaleAttrController {

    @Autowired
    private BaseSaleAttrService baseSaleAttrService;

    /**
     * 获取系统所有基础销售属性列表
     * 接口地址：GET http://localhost:8080/admin/product/baseSaleAttrList
     */
    @GetMapping("/baseSaleAttrList")
    public Result<List<BaseSaleAttr>> getBaseSaleAttrList() {
        try {
            // 调用service查询数据
            List<BaseSaleAttr> attrList = baseSaleAttrService.getBaseSaleAttrList();
            return Result.success(attrList, "查询基础销售属性成功");
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("查询基础销售属性失败：" + e.getMessage());
        }
    }
}