package com.example.vuetsspringboot.Service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.vuetsspringboot.entity.BaseSaleAttr;
import java.util.List;

public interface BaseSaleAttrService extends IService<BaseSaleAttr> {
//    查询所有基础销售属性，按排序字段升序
    List<BaseSaleAttr> getBaseSaleAttrList();
}