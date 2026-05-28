package com.example.vuetsspringboot.controller.admin.product;

import com.example.vuetsspringboot.Service.AttrInfoService;
import com.example.vuetsspringboot.vo.AttrInfoVo;
import com.example.vuetsspringboot.common.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/admin/product")
public class AttrInfoController {
    @Autowired
    private AttrInfoService attrInfoService;

    @GetMapping("/attrInfoList/{category1Id}/{category2Id}/{category3Id}")
    public Result<List<AttrInfoVo>> getAttrInfoList(
            @PathVariable Long category1Id,
            @PathVariable Long category2Id,
            @PathVariable Long category3Id
    ){
        List<AttrInfoVo> attrInfoList = attrInfoService.getAttrInfoList(category1Id, category2Id, category3Id);
        return Result.ok(attrInfoList);
    }
}