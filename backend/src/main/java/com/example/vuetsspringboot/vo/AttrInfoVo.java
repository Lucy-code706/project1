package com.example.vuetsspringboot.vo;

import lombok.Data;

@Data
public class AttrInfoVo {
    private Long attrId;
    private String attrName;
    private Long category3Id;
    // 核心修改：从List<AttrValueVo>改成String
    private String attrValueList;

    // 删掉没用的AttrValueVo内部类（暂时用不到）
    // @Data
    // public static class AttrValueVo {
    //     private Long attrValueId;
    //     private String valueName;
    // }
}