package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.Service.SkuInfoService;
import com.example.vuetsspringboot.entity.SkuAttrValue;
import com.example.vuetsspringboot.entity.SkuImage;
import com.example.vuetsspringboot.entity.SkuInfo;
import com.example.vuetsspringboot.entity.SkuSaleAttrValue;
import com.example.vuetsspringboot.mapper.SkuAttrValueMapper;
import com.example.vuetsspringboot.mapper.SkuImageMapper;
import com.example.vuetsspringboot.mapper.SkuInfoMapper;
import com.example.vuetsspringboot.mapper.SkuSaleAttrValueMapper;
import jakarta.annotation.Resource;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class SkuInfoServiceImpl extends ServiceImpl<SkuInfoMapper, SkuInfo> implements SkuInfoService {
    // 添加日志
    private static final Logger log = LoggerFactory.getLogger(SkuInfoServiceImpl.class);

    @Resource
    private SkuInfoMapper skuInfoMapper;
    @Resource
    private SkuAttrValueMapper skuAttrValueMapper;
    @Resource
    private SkuSaleAttrValueMapper skuSaleAttrValueMapper;
    @Resource
    private SkuImageMapper skuImageMapper;

    /**
     * 保存SKU信息（级联保存属性、图片）
     */
    @Transactional
    @Override
    public void saveSkuInfo(SkuInfo skuInfo) {
        if (skuInfo == null) {
            log.error("保存SKU失败：入参skuInfo为空");
            throw new IllegalArgumentException("SKU信息不能为空");
        }
        skuInfoMapper.insert(skuInfo);
        Long skuId = skuInfo.getId();
        log.info("保存SKU主数据成功，SKU ID：{}", skuId);

        // 保存平台属性
        if (skuInfo.getSkuAttrValueList() != null && !skuInfo.getSkuAttrValueList().isEmpty()) {
            skuInfo.getSkuAttrValueList().forEach(attrValue -> {
                attrValue.setSkuId(skuId);
                skuAttrValueMapper.insert(attrValue);
            });
            log.info("保存SKU平台属性成功，数量：{}", skuInfo.getSkuAttrValueList().size());
        }
        // 保存销售属性
        if (skuInfo.getSkuSaleAttrValueList() != null && !skuInfo.getSkuSaleAttrValueList().isEmpty()) {
            skuInfo.getSkuSaleAttrValueList().forEach(saleAttrValue -> {
                saleAttrValue.setSkuId(skuId);
                skuSaleAttrValueMapper.insert(saleAttrValue);
            });
            log.info("保存SKU销售属性成功，数量：{}", skuInfo.getSkuSaleAttrValueList().size());
        }
        // 保存SKU图片
        if (skuInfo.getSkuImageList() != null && !skuInfo.getSkuImageList().isEmpty()) {
            skuInfo.getSkuImageList().forEach(image -> {
                image.setSkuId(skuId);
                skuImageMapper.insert(image);
            });
            log.info("保存SKU图片成功，数量：{}", skuInfo.getSkuImageList().size());
        }
    }

    /**
     * 根据SPU ID查询SKU列表
     */
    @Override
    public List<SkuInfo> findBySpuId(Long spuId) {
        if (spuId == null || spuId <= 0) {
            log.error("查询SKU失败：SPU ID非法，值为：{}", spuId);
            throw new IllegalArgumentException("SPU ID不能为空且必须大于0");
        }
        List<SkuInfo> skuList = skuInfoMapper.selectBySpuId(spuId);
        log.info("根据SPU ID {}查询到SKU数量：{}", spuId, skuList.size());
        return skuList;
    }

    /**
     * 根据SPU ID批量删除SKU（级联删除属性、图片）
     */
    @Transactional
    @Override
    public void removeBySpuId(Long spuId) {
        List<SkuInfo> skuList = this.findBySpuId(spuId);
        if (skuList.isEmpty()) {
            log.warn("SPU ID {}下无SKU数据，无需删除", spuId);
            return;
        }
        for (SkuInfo skuInfo : skuList) {
            Long skuId = skuInfo.getId();
            skuAttrValueMapper.deleteBySkuId(skuId);
            skuSaleAttrValueMapper.deleteBySkuId(skuId);
            skuImageMapper.deleteBySkuId(skuId);
            skuInfoMapper.deleteById(skuId);
            log.info("删除SKU成功，SKU ID：{}", skuId);
        }
        log.info("批量删除SPU ID {}下的SKU完成，共删除{}个SKU", spuId, skuList.size());
    }

    /**
     * 查询SKU详情（含平台属性、销售属性、图片）
     */
    @Override
    public SkuInfo getSkuInfoWithAttr(Long skuId) {
        if (skuId == null || skuId <= 0) {
            log.error("查询SKU详情失败：SKU ID非法，值为：{}", skuId);
            throw new IllegalArgumentException("SKU ID不能为空且必须大于0");
        }
        // 查询SKU主数据
        SkuInfo skuInfo = this.getById(skuId);
        if (skuInfo == null) {
            log.warn("未查询到SKU ID {}的详情数据", skuId);
            return null;
        }
        // 查询平台属性
        List<SkuAttrValue> attrList = skuAttrValueMapper.selectBySkuIdWithName(skuId);
        log.info("SKU-{}的平台属性数据：{}", skuId, attrList);
        skuInfo.setSkuAttrValueList(attrList);
        // 查询销售属性
        List<SkuSaleAttrValue> saleList = skuSaleAttrValueMapper.selectBySkuIdWithName(skuId);
        log.info("SKU-{}的销售属性数据：{}", skuId, saleList);
        skuInfo.setSkuSaleAttrValueList(saleList);
        // 查询SKU图片
        List<SkuImage> imgList = skuImageMapper.selectBySkuId(skuId);
        log.info("SKU-{}的图片数据：{}", skuId, imgList);
        skuInfo.setSkuImageList(imgList);

        return skuInfo;
    }

    //删除单个SKU的方法
    @Transactional
    @Override
    public void deleteSkuById(Long skuId) {
        if (skuId == null || skuId <= 0) {
            log.error("删除SKU失败：SKU ID非法，值为：{}", skuId);
            throw new IllegalArgumentException("SKU ID不能为空且必须大于0");
        }
        // 级联删除关联数据
        skuAttrValueMapper.deleteBySkuId(skuId);
        skuSaleAttrValueMapper.deleteBySkuId(skuId);
        skuImageMapper.deleteBySkuId(skuId);
        skuInfoMapper.deleteById(skuId);
        log.info("删除单个SKU成功，SKU ID：{}", skuId);
    }
}