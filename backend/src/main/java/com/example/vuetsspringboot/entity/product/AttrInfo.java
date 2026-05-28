package com.example.vuetssspringboot.entity.product;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("pms_base_attr_info")
public class AttrInfo {
    @TableId(type = IdType.AUTO)
    private Long attrId;
    private String attrName;
    private Long category3Id;
    private Integer enabled;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}