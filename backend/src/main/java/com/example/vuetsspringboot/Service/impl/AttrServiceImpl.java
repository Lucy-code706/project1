package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.vuetsspringboot.Service.AttrService;
// 1. 替换旧实体类：AttrEntity → PmsBaseAttrInfo
import com.example.vuetsspringboot.entity.PmsBaseAttrInfo;
// 2. 替换旧实体类：AttrValueEntity → PmsBaseAttrValue
import com.example.vuetsspringboot.entity.PmsBaseAttrValue;
// 3. 替换Mapper泛型对应的实体类
import com.example.vuetsspringboot.mapper.AttrMapper;
import com.example.vuetsspringboot.mapper.AttrValueMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AttrServiceImpl implements AttrService {
    @Autowired
    private AttrMapper attrMapper;
    @Autowired
    private AttrValueMapper attrValueMapper;

    @Transactional
    @Override
    public boolean deleteAttrAndValue(Long attrId){
        attrValueMapper.deleteByAttrId(attrId);
        int deleteCount = attrMapper.deleteById(attrId);
        return deleteCount > 0;
    }
    public void saveOrUpdateAttr(PmsBaseAttrInfo attr){
        if (attr.getAttrId() == null || attr.getAttrId() == 0) {
            attrMapper.insert(attr);
        } else {
            attrMapper.updateById(attr);
            attrValueMapper.delete(new LambdaQueryWrapper<PmsBaseAttrValue>()
                    .eq(PmsBaseAttrValue::getAttrId, attr.getAttrId()));
        }
        Long attrId = attr.getAttrId();
        for (PmsBaseAttrValue value : attr.getAttrValueList()) {
            value.setAttrId(attrId);
            attrValueMapper.insert(value);
        }
    }
}