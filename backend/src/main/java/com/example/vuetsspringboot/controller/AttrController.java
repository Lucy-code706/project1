package com.example.vuetsspringboot.controller;

import com.example.vuetsspringboot.Service.AttrService;
// 1. 删除旧实体类导入
// import com.example.vuetsspringboot.entity.AttrEntity;
// 2. 导入新实体类 PmsBaseAttrInfo
import com.example.vuetsspringboot.entity.PmsBaseAttrInfo;
import com.example.vuetsspringboot.common.Result; // 导入统一返回结果类
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/admin/product")
public class AttrController {
    @Autowired
    private AttrService attrService;

    @DeleteMapping("/deleteAttr/{attrId}")
    public Result<String> deleteAttr(@PathVariable("attrId") Long attrId) {
        try {
            boolean deleteSuccess = attrService.deleteAttrAndValue(attrId);
            if (deleteSuccess) {
                return Result.success("属性删除成功");
            } else {
                return Result.fail("属性不存在，删除失败");
            }
        } catch (Exception e) {
            return Result.fail("删除失败：" + e.getMessage());
        }
    }

    @PostMapping("/saveAttrInfo")

    public Result<String> saveAttrInfo(@RequestBody PmsBaseAttrInfo attr) {
        attrService.saveOrUpdateAttr(attr);
        return Result.success("属性保存成功");
    }
}