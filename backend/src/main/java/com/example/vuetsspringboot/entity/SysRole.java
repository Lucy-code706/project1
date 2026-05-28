package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 角色实体类（对应sys_role表）
 * 用于存储系统角色信息，关联用户和权限
 */
@Data
@TableName("sys_role")
public class SysRole implements Serializable {
    // 序列化版本号，保证序列化/反序列化兼容性
    private static final long serialVersionUID = 1L;

    /**
     * 主键ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 角色名称
     */
    @NotBlank(message = "角色名称不能为空")
    @Size(min = 2, max = 50, message = "角色名称长度需在2-50之间")
    @TableField(value = "role_name")
    private String roleName;

    /**
     * 角色编码
     */
    @NotBlank(message = "角色编码不能为空")
    @Size(min = 2, max = 20, message = "角色编码长度需在2-20之间")
    @TableField(value = "role_code")
    private String roleCode;

    /**
     * 角色描述
     */
    @Size(max = 200, message = "角色描述长度不能超过200")
    @TableField(value = "description")
    private String description;

    /**
     * 角色状态：0-禁用 1-启用（默认1）
     */
    @TableField(value = "status")
    private Integer status = 1;

    /**
     * 逻辑删除标记：0-未删除 1-已删除
     */
    @TableField(value = "is_deleted")
    @TableLogic
    private Integer isDeleted = 0;

    /**
     * 创建时间
     */
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    /**
     * 更新时间
     */
    @TableField(value = "update_time", fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}