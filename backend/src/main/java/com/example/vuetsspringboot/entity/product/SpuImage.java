package com.example.vuetsspringboot.entity.product;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("pms_spu_image")
public class SpuImage {
    //    主键
    @TableId(type = IdType.AUTO)
    private Long id;
    //    SPU ID
    private Long spuId;
    //    商品ID
    private String imgUrl;
    //    1=主图 0=否
    private Integer isMain;
    //    排序字段
    private Integer sort;
    //    创建时间
    private LocalDateTime createTime;
}
