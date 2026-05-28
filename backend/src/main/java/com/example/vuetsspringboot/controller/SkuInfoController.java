package com.example.vuetsspringboot.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.vuetsspringboot.Service.SkuInfoService;
import com.example.vuetsspringboot.common.Result;
import com.example.vuetsspringboot.entity.SkuInfo;
import jakarta.annotation.Resource;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/admin/product")
public class SkuInfoController {
    private static final Logger logger = LoggerFactory.getLogger(SkuInfoController.class);

    @Resource
    private SkuInfoService skuInfoService;

    // 保存sku信息
    @PostMapping("/saveSkuInfo")
    public Result<Void> saveSkuInfo(@RequestBody SkuInfo skuInfo) {
        try {
            // 入参校验
            if (skuInfo.getSkuName() == null || skuInfo.getSkuName().trim().isEmpty()) {
                return Result.fail("SKU名称不能为空");
            }
            if (skuInfo.getPrice() == null) {
                return Result.fail("SKU价格不能为空");
            }

            // 调用服务层保存数据
            skuInfoService.saveSkuInfo(skuInfo);
            return Result.ok();
        } catch (Exception e) {
            logger.error("新增SKU失败", e);
            return Result.fail("新增SKU失败：" + e.getMessage());
        }
    }

    // SPU下已有SKU的接口
    @GetMapping("/findBySpuId/{spuId}")
    public Result<Object> findBySpuId(@PathVariable Long spuId) {
        try {
            //入参校验
            if (spuId == null || spuId <= 0) {
                return Result.fail("SPU ID不能为空且必须大于0");
            }
            //Result.ok() 传数据（匹配之前定义的Result.ok(T data)）
            return Result.ok(skuInfoService.findBySpuId(spuId));
        } catch (Exception e) {
            logger.error("查询SPU{}下SKU列表失败", spuId, e);
            return Result.fail("查询SKU列表失败：" + e.getMessage());
        }
    }

    // 分页查询SKU列表
    @GetMapping("/list/{page}/{limit}")
    public Result<IPage<SkuInfo>> getSkuList(@PathVariable Long page, @PathVariable Long limit) {
        try {
            //入参校验
            if (page == null || page <= 0) {
                return Result.fail("页码必须大于0");
            }
            if (limit == null || limit <= 0 || limit > 100) {
                return Result.fail("每页条数必须在1-100之间");
            }
            Page<SkuInfo> pageParam = new Page<>(page, limit);
            IPage<SkuInfo> pageModel = skuInfoService.page(pageParam);
            return Result.ok(pageModel);
        } catch (Exception e) {
            logger.error("分页查询SKU列表失败,页码:{},条数:{}", page, limit, e);
            return Result.fail("查询SKU列表失败：" + e.getMessage());
        }
    }

    // 上架SKU
    @GetMapping("/onSale/{skuId}")
    public Result<Void> onSale(@PathVariable Long skuId) {
        if (skuId == null || skuId <= 0) {
            return Result.fail("SKU ID不能为空");
        }
        try {
            SkuInfo skuInfo = new SkuInfo();
            skuInfo.setId(skuId);
            skuInfo.setIsSale(1); // 设置为上架状态
            skuInfoService.updateById(skuInfo);
            return Result.ok();
        } catch (Exception e) {
            logger.error("SKU上架失败,ID:{}", skuId, e);
            return Result.fail("SKU上架失败：" + e.getMessage());
        }
    }

    // 下架SKU
    @GetMapping("/cancelSale/{skuId}")
    public Result<Void> cancelSale(@PathVariable Long skuId) {
        if (skuId == null || skuId <= 0) {
            return Result.fail("SKU ID字段不能为空");
        }
        try {
            SkuInfo skuInfo = new SkuInfo();
            skuInfo.setId(skuId);
            skuInfo.setIsSale(0); // 设置为下架状态
            skuInfoService.updateById(skuInfo);
            return Result.ok();
        } catch (Exception e) {
            logger.error("SKU下架失败，ID：{}", skuId, e);
            return Result.fail("SKU下架失败：" + e.getMessage());
        }
    }

    // 查询SKU详情（含属性、图片）
    @GetMapping("/getSkuInfo/{skuId}")
    public Result<SkuInfo> getSkuInfo(@PathVariable Long skuId) {
        if (skuId == null || skuId <= 0) {
            return Result.fail("SKU ID不能为空");
        }
        try {
            //调用带属性/图片的查询方法，适配前端轮播图
            SkuInfo skuInfo = skuInfoService.getSkuInfoWithAttr(skuId);
            if (skuInfo != null) {
                return Result.ok(skuInfo);
            } else {
                return Result.fail("该SKU不存在");
            }
        } catch (Exception e) {
            logger.error("查询SKU详情失败,ID:{}", skuId, e);
            return Result.fail("查询SKU失败：" + e.getMessage());
        }
    }

    //单个删除SKU的接口
    @DeleteMapping("/deleteSku/{skuId}")
    public Result<Void> deleteSku(@PathVariable Long skuId) {
        if (skuId == null || skuId <= 0) {
            return Result.fail("SKU ID不能为空");
        }
        try {
            skuInfoService.deleteSkuById(skuId);
            return Result.ok();
        } catch (Exception e) {
            logger.error("删除SKU失败,ID:{}", skuId, e);
            return Result.fail("删除SKU失败：" + e.getMessage());
        }
    }

    //批量删除SPU下所有SKU的接口
    @DeleteMapping("/removeBySpuId/{spuId}")
    public Result<Void> removeBySpuId(@PathVariable Long spuId) {
        if (spuId == null || spuId <= 0) {
            return Result.fail("SPU ID不能为空");
        }
        try {
            skuInfoService.removeBySpuId(spuId);
            return Result.ok();
        } catch (Exception e) {
            logger.error("批量删除SPU{}下SKU失败", spuId, e);
            return Result.fail("批量删除SKU失败：" + e.getMessage());
        }
    }
}