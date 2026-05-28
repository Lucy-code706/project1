package com.example.vuetsspringboot.controller;

import com.example.vuetsspringboot.Service.SpuInfoService;
import com.example.vuetsspringboot.entity.PmsSpuInfo;
import com.example.vuetsspringboot.common.Result;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;
import java.util.List;

@RestController
@RequestMapping("/admin/product")
public class SpuSaleAttrController {
    private static final Logger log = LoggerFactory.getLogger(SpuSaleAttrController.class);

    @Autowired
    private SpuInfoService spuInfoService;

    @GetMapping("/spuSaleAttrList/{spuId}")
    public Result<List<PmsSpuInfo.SpuSaleAttr>> getSpuSaleAttrList(
            @PathVariable("spuId") Long spuId
    ){
        try{
            //  参数校验
            if (spuId == null || spuId <=0){
                log.warn("查询销售属性失败：SPU ID非法，spuId={}", spuId);
                return Result.fail("SPU ID必须为正整数");
            }

            // 调用Service查询数据
            List<PmsSpuInfo.SpuSaleAttr> saleAttrList = spuInfoService.getSaleAttrBySpuId(spuId);
            if (saleAttrList == null) {
                saleAttrList = new ArrayList<>();
                log.info("SPU ID={} 的销售属性为null，已兜底为空数组", spuId);
            }
            if (saleAttrList.isEmpty()){
                log.info("SPU ID={} 未查询到销售属性数据", spuId);
                return Result.success(saleAttrList, "未查询到SPU销售属性");
            }
            log.info("SPU ID={} 查询到{}条销售属性数据", spuId, saleAttrList.size());
            return Result.success(saleAttrList, "查询成功");
        } catch (Exception e) {
            log.error("查询SPU销售属性失败，spuId={}", spuId, e);
            return Result.fail("查询失败：" + e.getMessage());
        }
    }
}