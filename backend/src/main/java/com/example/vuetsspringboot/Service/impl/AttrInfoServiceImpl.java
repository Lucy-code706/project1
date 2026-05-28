package com.example.vuetsspringboot.Service.impl;

import com.example.vuetsspringboot.mapper.AttrInfoMapper;
import com.example.vuetsspringboot.Service.AttrInfoService; // 导入大写S的Service包
import com.example.vuetsspringboot.vo.AttrInfoVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class AttrInfoServiceImpl implements AttrInfoService {

    @Autowired
    private AttrInfoMapper attrInfoMapper;

    @Override
    public List<AttrInfoVo> getAttrInfoList(Long category1Id, Long category2Id, Long category3Id) {
        Integer count = attrInfoMapper.checkCategoryLevel(category1Id, category2Id, category3Id);
        if (count == 0) {
            throw new RuntimeException("分类层级不合法");
        }
        return attrInfoMapper.getAttrInfoByCategory3Id(category3Id);
    }
}