package com.example.vuetsspringboot.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 角色权限关联实体类
 */
@Data
@TableName("sys_role_permission")
public class SysRolePermission implements Serializable {
    // 序列化版本号，保证序列化/反序列化兼容性
    private static final long serialVersionUID = 1L;

    /**
     * 主键ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 角色ID（关联sys_role表的id）
     */
    private Long roleId;

    /**
     * 权限ID（关联sys_permission表的id）
     */
    private Long permissionId;

    /**
     * 逻辑删除标记：0-未删除 1-已删除
     */
    @TableField(value = "is_deleted")
    @TableLogic
    private Integer isDeleted = 0;

    /**
     * 创建时间（权限分配时间）
     */
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    /**
     * 更新时间（权限修改时间）
     */
    @TableField(value = "update_time", fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}