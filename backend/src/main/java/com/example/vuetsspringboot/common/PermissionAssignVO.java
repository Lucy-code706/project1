package com.example.vuetsspringboot.common;

import com.example.vuetsspringboot.entity.SysPermission;
import lombok.Data;
import java.util.List;

/**
 * 权限分配返回VO：全量权限树 + 角色已选权限ID
 */
@Data
public class PermissionAssignVO {
    // 全量权限树（前端渲染树形结构）
    private List<SysPermission> permissionTree;
    // 该角色已选的权限ID列表（前端回显勾选状态）
    private List<Long> checkedPermissionIds;
}