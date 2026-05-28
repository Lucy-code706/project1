package com.example.vuetsspringboot.controller;

import com.example.vuetsspringboot.Service.SpuImageService;
import com.example.vuetsspringboot.common.Result;
import com.example.vuetsspringboot.entity.product.SpuImage;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/admin/product")
public class SpuImageController {
    @Autowired
    private SpuImageService spuImageService;

    @GetMapping("/spuImageList/{spuId}")
    public Result<List<SpuImage>> getSpuImageList(@PathVariable Long spuId){
     try{
         if (spuId == null || spuId <= 0){
             return Result.fail("SPU ID参数不合法");
         }
         List<SpuImage> imageList = spuImageService.getImagesBySpuId(spuId);
         return Result.success(imageList);
     }catch (Exception e){
         e.printStackTrace();
         return Result.fail("查询商品图片失败："+e.getMessage());
     }
    }
}
