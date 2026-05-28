package com.example.vuetsspringboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.vuetsspringboot.entity.SysRolePermission;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface SysRolePermissionMapper extends BaseMapper<SysRolePermission> {

    /**
     * 根据角色ID删除所有关联权限
     */
    @Delete("UPDATE sys_role_permission SET is_deleted = 1, update_time = NOW() WHERE role_id = #{roleId} AND is_deleted = 0")
    int deleteByRoleId(@Param("roleId") Long roleId); // 改void为int

    /**
     * 批量插入角色权限关联数据
     */
    @Insert("<script>" +
            "INSERT INTO sys_role_permission (role_id, permission_id, is_deleted, create_time, update_time) " +
            "VALUES " +
            "<foreach collection='permissionIds' item='permissionId' separator=','>" +
            "(#{roleId}, #{permissionId}, 0, NOW(), NOW())" +
            "</foreach>" +
            "</script>")
    int batchInsert(@Param("roleId") Long roleId, @Param("permissionIds") List<Long> permissionIds); // 改void为int

    /**
     * 批量删除角色的指定权限
     */
    @Delete("<script>" +
            "UPDATE sys_role_permission SET is_deleted = 1, update_time = NOW() " +
            "WHERE role_id = #{roleId} AND permission_id IN " +
            "<foreach collection='permissionIds' item='permissionId' open='(' separator=',' close=')'>" +
            "#{permissionId}" +
            "</foreach>" +
            "AND is_deleted = 0" +
            "</script>")
    int batchDeleteByRoleIdAndPermissionIds(@Param("roleId") Long roleId, @Param("permissionIds") List<Long> permissionIds); // 改void为int
    /**
     * 批量删除指定权限的所有角色关联
     */
    @Delete("<script>" +
            "UPDATE sys_role_permission SET is_deleted = 1, update_time = NOW() " +
            "WHERE permission_id IN " +
            "<foreach collection='permissionIds' item='permissionId' open='(' separator=',' close=')'>" +
            "#{permissionId}" +
            "</foreach>" +
            "AND is_deleted = 0" +
            "</script>")
    int batchDeleteByPermissionIds(@Param("permissionIds") List<Long> permissionIds);
}