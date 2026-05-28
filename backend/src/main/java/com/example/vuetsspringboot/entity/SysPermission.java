package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

@Data
@TableName("sys_permission")
public class SysPermission implements Serializable {
    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long pid;

    private String name;

    @TableField("permission_code")
    private String permissionCode;

    private String toCode;
    private Integer type;
    private Integer status;
    private Integer level;
    private Integer sort;
    private String path;
    private String component;
    private Integer isDeleted;
    private Date createTime;
    private Date updateTime;

    // 非数据库字段
    @TableField(exist = false)
    private List<SysPermission> children;
    @TableField(exist = false)
    private String label;

    public String getLabel() {
        return this.name == null ? "" : this.name;
    }
}