package com.example.vuetsspringboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.vuetsspringboot.entity.SysPermission;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface SysPermissionMapper extends BaseMapper<SysPermission> {
    List<SysPermission> selectPermissionByRoleId(@Param("roleId") Long roleId);

    List<SysPermission> selectPermissionByUserId(@Param("userId") Long userId);

    @Select("SELECT * FROM sys_permission WHERE is_deleted = 0 ORDER BY pid ASC, sort ASC")
    List<SysPermission> selectPermissionTree();

    List<Long> selectPermissionIdsByRoleId(@Param("roleId") Long roleId);

    default List<SysPermission> selectAllPermission() {
        return selectList(
                new LambdaQueryWrapper<SysPermission>()
                        .eq(SysPermission::getIsDeleted, 0)
                        .orderByAsc(SysPermission::getPid)
                        .orderByAsc(SysPermission::getSort)
        );
    }
    default List<SysPermission> selectChildrenByParentId(@Param("parentId") Long parentId) {
        return selectList(
                new LambdaQueryWrapper<SysPermission>()
                        .eq(SysPermission::getPid, parentId)
                        .eq(SysPermission::getIsDeleted, 0)
                        .orderByAsc(SysPermission::getSort)
        );
    }
}