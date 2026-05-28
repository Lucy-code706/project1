package com.example.vuetsspringboot.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.vuetsspringboot.entity.PmsSpuInfo;
import com.example.vuetsspringboot.common.Result;
import com.example.vuetsspringboot.Service.SpuInfoService;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * SPU信息控制器
 */
@RestController
@RequestMapping("/admin/product")
public class SpuInfoController {

    private static final Logger logger = LoggerFactory.getLogger(SpuInfoController.class);
    private final SpuInfoService spuInfoService;

    public SpuInfoController(SpuInfoService spuInfoService) {
        this.spuInfoService = spuInfoService;
    }

    /**
     * 分页查询三级分类下的SPU列表
     */
    @GetMapping("/spu")
    public Result<Map<String, Object>> getSpuList(
            @RequestParam Long pageNo,
            @RequestParam Long pageSize,
            @RequestParam Long category3Id) {
        // 参数校验
        if (category3Id == null || category3Id <= 0) {
            return Result.fail("三级分类ID不能为空且必须为正数");
        }

        try {
            // 1. 创建分页对象
            Page<PmsSpuInfo> page = new Page<>(pageNo, pageSize);

            // 2. 构建查询条件
            LambdaQueryWrapper<PmsSpuInfo> queryWrapper = new LambdaQueryWrapper<>();
            queryWrapper.eq(PmsSpuInfo::getCategory3Id, category3Id);

            // 3. 执行分页查询
            IPage<PmsSpuInfo> spuPage = spuInfoService.page(page, queryWrapper);

            // 4. 构造前端分页数据结构
            Map<String, Object> resultMap = new HashMap<>();
            resultMap.put("records", spuPage.getRecords());
            resultMap.put("total", spuPage.getTotal());
            resultMap.put("size", spuPage.getSize());
            resultMap.put("current", spuPage.getCurrent());

            return Result.success(resultMap, "查询SPU列表成功");
        } catch (Exception e) {
            logger.error("查询SPU列表失败，分类ID：{}，页码：{}，页大小：{}", category3Id, pageNo, pageSize, e);
            return Result.fail("查询SPU列表失败：" + e.getMessage());
        }
    }

    /**
     * 新增SPU
     */
    @PostMapping("/saveSpuInfo")
    public Result<String> saveSpuInfo(@RequestBody PmsSpuInfo spuInfo) {
        if (spuInfo == null || spuInfo.getSpuName() == null || spuInfo.getSpuName().trim().isEmpty()) {
            return Result.fail("SPU名称不能为空");
        }
        if (spuInfo.getCategory3Id() == null || spuInfo.getCategory3Id() <= 0) {
            return Result.fail("三级分类ID不能为空");
        }
        try {
            boolean save = spuInfoService.save(spuInfo);
            if (save) {
                logger.info("新增SPU成功，名称：{}，分类ID：{}", spuInfo.getSpuName(), spuInfo.getCategory3Id());
                return Result.success("新增SPU成功");
            } else {
                return Result.fail("新增SPU失败");
            }
        } catch (Exception e) {
            logger.error("新增SPU失败，信息：{}", spuInfo, e);
            return Result.fail("新增SPU失败：" + e.getMessage());
        }
    }

    /**
     * 修改SPU
     */
    @PostMapping("/updateSpuInfo")
    public Result<String> updateSpuInfo(@RequestBody PmsSpuInfo spuInfo) {
        if (spuInfo == null || spuInfo.getId() == null || spuInfo.getId() <= 0) {
            return Result.fail("SPU ID不能为空");
        }
        if (spuInfo.getSpuName() == null || spuInfo.getSpuName().trim().isEmpty()) {
            return Result.fail("SPU名称不能为空");
        }
        try {
            boolean update = spuInfoService.updateById(spuInfo);
            if (update) {
                logger.info("修改SPU成功，ID：{}，名称：{}", spuInfo.getId(), spuInfo.getSpuName());
                return Result.success("修改SPU成功");
            } else {
                return Result.fail("修改SPU失败（SPU不存在或未修改）");
            }
        } catch (Exception e) {
            logger.error("修改SPU失败，信息：{}", spuInfo, e);
            return Result.fail("修改SPU失败：" + e.getMessage());
        }
    }

    /**
     * 删除SPU
     */
    @DeleteMapping("/deleteSpuInfo/{spuId}")
    public Result<String> deleteSpuInfo(@PathVariable Long spuId) {
        if (spuId == null || spuId <= 0) {
            return Result.fail("SPU ID不能为空且必须为正数");
        }
        try {
            boolean remove = spuInfoService.removeById(spuId);
            if (remove) {
                logger.info("删除SPU成功，ID：{}", spuId);
                return Result.success("删除SPU成功");
            } else {
                return Result.fail("删除SPU失败（SPU不存在）");
            }
        } catch (Exception e) {
            logger.error("删除SPU失败，ID：{}", spuId, e);
            return Result.fail("删除SPU失败：" + e.getMessage());
        }
    }
    /**
     * SPU图片上传接口
     * 前端请求地址：POST /admin/product/fileUpload
     */
    @PostMapping("/fileUpload")
    public Result<Map<String, String>> fileUpload(@RequestParam("file") MultipartFile file) {
        if (file.isEmpty()) {
            return Result.fail("上传文件不能为空");
        }
        try {
            String rootPath = "D:/project/vue-TS/photo/";
            File rootDir = new File(rootPath);
            if (!rootDir.exists()) {
                rootDir.mkdirs();
            }
            String originalFilename = file.getOriginalFilename();
            String suffix = originalFilename.substring(originalFilename.lastIndexOf("."));
            String newFileName = UUID.randomUUID().toString().replace("-", "") + suffix;
            File targetFile = new File(rootDir, newFileName);
            file.transferTo(targetFile);
            String fileUrl = "http://localhost:8080/upload/logo/" + newFileName;
            Map<String, String> resultMap = new HashMap<>();
            resultMap.put("imgUrl", fileUrl);
            resultMap.put("imgName", originalFilename);

            logger.info("图片上传成功，访问路径：{}，物理路径：{}", fileUrl, targetFile.getAbsolutePath());
            return Result.success(resultMap, "图片上传成功");
        } catch (IOException e) {
            logger.error("图片上传异常", e);
            return Result.fail("图片上传失败：" + e.getMessage());
        }
    }
    @DeleteMapping("deleteSpu/{spuId}")
    public Result<Void> deleteSpu(@PathVariable Long spuId){
        if (spuId == null || spuId <=0){
            return Result.fail("SPU ID不能为空");
        }
        boolean success = spuInfoService.removeById(spuId);
        if (success){
            return Result.ok("删除SPU成功");
        }else {
            return Result.fail("删除SPU失败，该SPU不存在");
        }
    }
}