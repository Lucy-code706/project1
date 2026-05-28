package com.example.vuetsspringboot.controller.admin.product;

import com.example.vuetsspringboot.common.Result;
import com.example.vuetsspringboot.entity.product.Trademark;
import com.example.vuetsspringboot.Service.TrademarkService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.util.UUID;

@RestController
@RequestMapping("/admin/product/baseTrademark")
public class TrademarkController {
    @Autowired
    private TrademarkService trademarkService;

    // 添加品牌
    @PostMapping("/save")
    public Result save(@RequestBody Trademark trademark) {
        // 校验参数
        if (StringUtils.isEmpty(trademark.getTmName())) {
            return Result.fail("品牌名不能为空");
        }
        boolean success = trademarkService.save(trademark);
        if (success) {
            return Result.ok("品牌添加成功");
        } else {
            return Result.fail("品牌添加失败，品牌名已存在");
        }
    }

    // 修改品牌接口
    @PutMapping("/update")
    public Result update(@RequestBody Trademark trademark) {
        if (trademark.getId() == null || trademark.getId() <= 0) {
            return Result.fail("修改失败，品牌ID不能为空");
        }
        if (StringUtils.isEmpty(trademark.getTmName())) {
            return Result.fail("修改失败，品牌名不能为空");
        }
        boolean success = trademarkService.updateById(trademark);
        if (success) {
            return Result.ok("品牌修改成功");
        } else {
            return Result.fail("品牌修改失败，品牌名已存在或品牌不存在");
        }
    }

    //LOGO文件上传接口
    @PostMapping("/uploadLogo")
    public Result<String> uploadLogo(@RequestParam("file") MultipartFile file) {
        // 1. 校验是否选了文件
        if (file.isEmpty()) {
            return Result.fail("请选择要上传的LOGO图片");
        }
        String uploadPath = "D:/project/vue-TS/photo/";
        System.out.println("图片存储路径："+uploadPath);

        File dir = new File(uploadPath);
        if (!dir.exists()) {
            dir.mkdirs();
        }
        String originalName = file.getOriginalFilename();
        if (originalName == null || !originalName.contains(".")) {
            return Result.fail("请上传合法的图片文件（jpg/png/jpeg）");
        }
        String suffix = originalName.substring(originalName.lastIndexOf("."));
        String newFileName = UUID.randomUUID() + suffix;

        try {
            file.transferTo(new File(uploadPath + newFileName));
            String logoUrl = "/upload/logo/" + newFileName;
            return Result.ok(logoUrl);
        } catch (IOException e) {
            e.printStackTrace();
            return Result.fail("图片上传失败，请重试");
        }
    }
    //    删除品牌接口
    @DeleteMapping("/remove/{id}")
    public Result removeTrademark(@PathVariable Long id){
        if (id == null || id <=0){
            return Result.fail("删除失败，品牌ID不能为空且必须为正数");
        }
        boolean success = trademarkService.removeById(id);
        if(success){
            return Result.ok("品牌删除成功");
        }else {
            return Result.fail("品牌删除失败，该品牌不存在");
        }
    }
}