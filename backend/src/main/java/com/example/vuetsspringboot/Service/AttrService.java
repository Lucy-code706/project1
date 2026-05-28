package com.example.vuetsspringboot.Service;
import com.example.vuetsspringboot.entity.PmsBaseAttrInfo;

public interface AttrService {
    void saveOrUpdateAttr(PmsBaseAttrInfo attr);
    boolean deleteAttrAndValue(Long attrId);
}