package com.example.vuetsspringboot.Service;

import com.example.vuetsspringboot.vo.AttrInfoVo;
import java.util.List;

public interface AttrInfoService {
    List<AttrInfoVo> getAttrInfoList(Long category1Id, Long category2Id, Long category3Id);
}